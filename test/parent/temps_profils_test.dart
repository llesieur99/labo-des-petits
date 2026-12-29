import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/adaptation.dart';
import 'package:jeux_enfants/core/progression/collants.dart';
import 'package:jeux_enfants/core/progression/depot_sqlite.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/features/shell/portail_app.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  test(
    'Le premier profil persiste sur disque après fermeture et réouverture',
    () async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final dossier = await Directory.systemTemp.createTemp('labo-profil-');
      final chemin = '${dossier.path}/profil.db';
      addTearDown(() => dossier.delete(recursive: true));
      final depot = DepotSqlite(cheminBase: chemin);
      await depot.initialiser();
      final shell = ShellController(
        depot: depot,
        reglages: await Reglages.charger(),
      );
      await shell.initialiser();
      expect(shell.profils, isEmpty);
      await shell.creerProfil('Test', 'lapin', 6);
      final id = shell.profilActif!.id!;
      shell.dispose();
      await depot.fermer();

      final nouveau = DepotSqlite(cheminBase: chemin);
      await nouveau.initialiser();
      addTearDown(nouveau.fermer);
      final relance = ShellController(
        depot: nouveau,
        reglages: await Reglages.charger(),
      );
      addTearDown(relance.dispose);
      await relance.initialiser();
      final profil = relance.profils.single;
      expect(relance.profilActif, same(profil));
      expect(profil.id, id);
      expect(profil.nom, 'Test');
      expect(profil.avatar, 'lapin');
      expect(profil.ageDeclare, 6);
    },
  );
  test(
    'temps fractionné, reprise du compteur 1.3 et changement de jour',
    () async {
      SharedPreferences.setMockInitialValues({
        'minutes.1': 12,
        'jour.1': '2026-12-15',
      });
      var date = DateTime(2026, 12, 15);
      final prefs = await SharedPreferences.getInstance();
      final r = Reglages(prefs, horloge: () => date);
      await r.setLimiteMinutes(1, 15);
      for (var i = 0; i < 2; i++) {
        await r.ajouterTemps(1, const Duration(seconds: 50));
      }
      expect(Reglages(prefs, horloge: () => date).tempsJoue(1).inSeconds, 820);
      await r.ajouterTemps(1, const Duration(seconds: 80));
      expect(r.peutJouer(1), false);
      await r.prolonger(1);
      expect(r.tempsRestant(1), const Duration(minutes: 5));
      date = date.add(const Duration(days: 1));
      expect(r.tempsRestant(1), const Duration(minutes: 15));
      for (final m in [15, 30, 45, 0]) {
        await r.remettreTempsAZero(1);
        await r.setLimiteMinutes(1, m);
        await r.ajouterMinutes(1, m);
        expect(r.peutJouer(1), m == 0);
      }
    },
  );
  test(
    'SQLite réutilise un identifiant sans hériter des préférences',
    () async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final d = DepotSqlite(cheminBase: inMemoryDatabasePath);
      await d.initialiser();
      addTearDown(d.fermer);
      final r = await Reglages.charger();
      final shell = ShellController(depot: d, reglages: r);
      await shell.initialiser();
      await shell.creerProfil('A', 'chat', 4);
      final a = shell.profilActif!.id!;
      await r.marquerGuideVu(a, 'trace');
      await r.setLimiteMinutes(a, 30);
      await shell.creerProfil('B', 'chat', 5);
      final b = shell.profilActif!.id!;
      await r.setLimiteMinutes(b, 15);
      await r.ajouterMinutes(b, 15);
      await r.marquerGuideVu(b, 'trace');
      for (final profil in shell.profils) {
        await d.enregistrerEtat(
          AdaptationDouce.etatInitial(
            profilId: profil.id!,
            activiteId: 'rimes',
            palier: profil.palierDeDepart,
          ).copieAvec(partiesJouees: 5, meilleureEtoile: 3),
        );
      }
      await shell.supprimerProfil(b);
      expect(shell.profilActif, isNull);
      expect(r.profilActifId, isNull);
      await shell.creerProfil('C', 'chat', 6);
      expect(shell.profilActif!.id, b);
      expect(r.tempsJoue(b), Duration.zero);
      expect(r.limiteMinutes(b), 0);
      expect(r.guideVu(b, 'trace'), false);
      expect(r.guideVu(a, 'trace'), true);
      expect(r.limiteMinutes(a), 30);
      final relance = ShellController(
        depot: d,
        reglages: await Reglages.charger(),
      );
      await relance.initialiser();
      expect(relance.profilActif, isNull);
      expect(relance.reglages.tempsJoue(b), Duration.zero);
      expect(await d.etats(b), isEmpty);
      final etat = await d.etat(a, 'rimes');
      expect(TypeCollant.values.every((type) => type.gagne(etat)), isTrue);
      expect(relance.reglages.limiteMinutes(a), 30);
      await shell.supprimerProfil(a);
      await shell.supprimerProfil(b);
      expect(shell.profils, isEmpty);
      expect(r.profilActifId, isNull);
    },
  );
  testWidgets('temps épuisé en paysage, retour au choix des enfants', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final r = await Reglages.charger();
    final shell = ShellController(depot: DepotMemoire(), reglages: r);
    await shell.initialiser();
    await shell.creerProfil('A', 'chat', 4);
    await shell.creerProfil('B', 'chat', 4);
    await r.setLimiteMinutes(2, 15);
    await r.ajouterMinutes(2, 15);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: shell,
        child: const MaterialApp(home: PortailApp()),
      ),
    );
    expect(find.byType(EcranBonneJournee), findsOneWidget);
    final changer = find.bySemanticsLabel('Changer de joueur');
    await tester.ensureVisible(changer);
    await tester.tap(changer);
    await tester.pump();
    expect(shell.profilActif, isNull);
    expect(tester.takeException(), isNull);
  });
}
