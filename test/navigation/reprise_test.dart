import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/audio/lecteur_audio.dart';
import 'package:jeux_enfants/core/audio/manifeste_audio.dart';
import 'package:jeux_enfants/core/audio/say_kit.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/adaptation.dart';
import 'package:jeux_enfants/core/progression/depot.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/core/micro/mic_kit.dart';
import 'package:jeux_enfants/features/accueil/accueil_screen.dart';
import 'package:jeux_enfants/features/jeu/jeu_screen.dart';
import 'package:jeux_enfants/features/parent/parent_screen.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final parent in [true, false]) {
    testWidgets(
      parent
          ? 'bilan parent avec texte doublé sur petit écran'
          : 'reprise distincte par profil après redémarrage',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        SharedPreferences.setMockInitialValues({});
        final r = await Reglages.charger();
        final d = DepotMemoire();
        final a = await d.creerProfil(nom: 'A', avatar: 'chat', ageDeclare: 5);
        for (final ligne in [('rimes', 1), ('motcache', 4), ('lettre', 8)]) {
          await d.enregistrerEtat(
            AdaptationDouce.etatInitial(
              profilId: a.id!,
              activiteId: ligne.$1,
              palier: Palier.a5,
            ).copieAvec(
              niveau: ligne.$2,
              partiesJouees: 5,
              meilleureEtoile: 3,
              maitrise: ligne.$2 == 8,
            ),
          );
        }
        await r.memoriserJeu(a.id!, 'motcache');
        final shell = ShellController(
          depot: d,
          reglages: await Reglages.charger(),
        );
        await shell.initialiser();
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<Reglages>.value(value: r),
              Provider<Micro>.value(value: MicroFactice()),
              Provider<DepotProgression>.value(value: d),
              Provider<SayKit>.value(
                value: SayKit(
                  repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
                  lecteur: LecteurFactice(),
                ),
              ),
              ChangeNotifierProvider.value(value: shell),
            ],
            child: MaterialApp(
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(parent ? 2 : 1)),
                child: child!,
              ),
              home: parent ? const ParentScreen() : const AccueilScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        if (parent) {
          await tester.scrollUntilVisible(find.text('12/192 collants'), 180);
          await tester.pumpAndSettle();
          for (final n in [1, 4, 8]) {
            expect(find.textContaining('Niveau $n/8'), findsOneWidget);
          }
          expect(find.textContaining('3/48 jeux découverts'), findsOneWidget);
        } else {
          final bouton = find.byKey(const ValueKey('accueil.continuer'));
          expect(find.textContaining('Niveau 4 · 4/4'), findsOneWidget);
          await tester.tap(bouton);
          await tester.pumpAndSettle();
          expect(
            tester.widget<JeuScreen>(find.byType(JeuScreen)).activite.id,
            'motcache',
          );
          Navigator.of(tester.element(find.byType(JeuScreen))).pop();
          await tester.pumpAndSettle();
          await shell.creerProfil('B', 'chat', 5);
          await tester.pumpAndSettle();
          expect(bouton, findsNothing);
          await shell.choisirProfil(a);
          await tester.pumpAndSettle();
          expect(bouton, findsOneWidget);
          await r.setLimiteMinutes(a.id!, 15);
          await r.ajouterMinutes(a.id!, 15);
          shell.actualiserTemps();
          await tester.pumpAndSettle();
          expect(bouton, findsNothing);
          await r.remettreTempsAZero(a.id!);
          await r.oublierJeu(a.id!);
          shell.actualiserAccueil();
          await tester.pumpAndSettle();
          expect(bouton, findsNothing);
          await r.memoriserJeu(a.id!, 'rimes');
          await shell.supprimerProfil(a.id!);
          expect(r.dernierJeu(a.id!), isNull);
          shell.actualiserAccueil();
          await tester.pumpAndSettle();
          expect(bouton, findsNothing);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }
}
