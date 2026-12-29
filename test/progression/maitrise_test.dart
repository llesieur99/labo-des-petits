import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/progression/adaptation.dart';
import 'package:jeux_enfants/core/progression/collants.dart';
import 'package:jeux_enfants/core/progression/depot_sqlite.dart';
import 'package:jeux_enfants/core/progression/modele.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  test('migration 1.3 sans perte ni maîtrise fictive', () async {
    final dossier = await Directory.systemTemp.createTemp('labo-migration-');
    final chemin = '${dossier.path}/essai.db';
    final ancien = await openDatabase(
      chemin,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''CREATE TABLE etats_activite (
            profil_id INTEGER NOT NULL,
            activite_id TEXT NOT NULL,
            palier TEXT NOT NULL,
            niveau INTEGER NOT NULL,
            aides TEXT NOT NULL DEFAULT '[]',
            fenetre TEXT NOT NULL DEFAULT '[]',
            parties_jouees INTEGER NOT NULL DEFAULT 0,
            meilleure_etoile INTEGER NOT NULL DEFAULT 0,
            depuis_parent INTEGER NOT NULL DEFAULT 0,
            maj_le INTEGER NOT NULL,
            PRIMARY KEY (profil_id, activite_id)
          )''');
        await db.insert('etats_activite', {
          'profil_id': 1,
          'activite_id': 'rimes',
          'palier': 'a4',
          'niveau': 8,
          'parties_jouees': 14,
          'meilleure_etoile': 3,
          'maj_le': 10,
        });
      },
    );
    await ancien.close();
    final nouveau = DepotSqlite(cheminBase: chemin);
    await nouveau.initialiser();
    addTearDown(nouveau.fermer);
    final avant = (await nouveau.etat(1, 'rimes'))!;
    expect(avant.niveau, 8);
    expect(avant.partiesJouees, 14);
    expect(nombreCollants(avant), 4);
    expect(avant.maitrise, false);
    await nouveau.enregistrerEtat(avant.copieAvec(maitrise: true));
    await nouveau.fermer();
    await nouveau.initialiser();
    expect((await nouveau.etat(1, 'rimes'))!.maitrise, true);
  });
  test(
    'quatre collants, accès au niveau 8 et maîtrise sont distincts',
    () async {
      final depot = DepotSqlite(cheminBase: inMemoryDatabasePath);
      await depot.initialiser();
      addTearDown(depot.fermer);
      final profil = await depot.creerProfil(
        nom: 'Test',
        avatar: 'chat',
        ageDeclare: 4,
      );
      var etat = AdaptationDouce.etatInitial(
        profilId: profil.id!,
        activiteId: 'rimes',
        palier: Palier.a4,
      );
      void jouer(int bonnes) {
        etat = AdaptationDouce.apresPartie(
          etat,
          ResumePartie(items: 5, reussisDuPremierCoup: bonnes),
          nbNiveaux: 8,
        );
      }

      jouer(5);
      for (var i = 0; i < 4; i++) {
        jouer(3);
      }
      expect(etat.niveau, 1);
      expect(nombreCollants(etat), 4);
      expect(etat.maitrise, false);
      for (var i = 0; i < 14; i++) {
        jouer(4);
      }
      expect(etat.niveau, 8);
      expect(etat.maitrise, false);
      jouer(3);
      expect(etat.maitrise, false);
      jouer(4);
      expect(etat.maitrise, true);
      for (var i = 0; i < 3; i++) {
        jouer(0);
      }
      expect(etat.niveau, 7);
      expect(etat.maitrise, true);
      await depot.enregistrerEtat(etat);
      expect((await depot.etat(profil.id!, 'rimes'))!.maitrise, true);
      expect(etat.copieAvec(palier: Palier.a5).maitrise, false);
      await depot.remettreAZero(profil.id!);
      expect(await depot.etats(profil.id!), isEmpty);
    },
  );
}
