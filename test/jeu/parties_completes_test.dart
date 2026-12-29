import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/audio/lecteur_audio.dart';
import 'package:jeux_enfants/core/audio/manifeste_audio.dart';
import 'package:jeux_enfants/core/audio/say_kit.dart';
import 'package:jeux_enfants/core/contenu/catalogue.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/depot.dart';
import 'package:jeux_enfants/core/progression/adaptation.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/features/jeu/fin_de_partie.dart';
import 'package:jeux_enfants/core/widgets/cible_tactile.dart';
import 'package:jeux_enfants/features/jeu/jeu_controller.dart';
import 'package:jeux_enfants/features/jeu/jeu_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/commencer_guide.dart';
import '../support/jouer_manche.dart';

void main() {
  for (final activite in catalogueActivites) {
    for (final age in [4, 5, 6, 7]) {
      for (var etape = 1; etape <= 8; etape++) {
        final compact = const [4, 6, 7].contains(etape);
        testWidgets(
          '${activite.id} $age ans étape $etape : partie complète, récompense, rejeu et retour',
          (tester) async {
            tester.view.physicalSize = compact
                ? const Size(320, 568)
                : const Size(390, 844);
            tester.view.devicePixelRatio = 1;
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            SharedPreferences.setMockInitialValues({});
            final reglages = await Reglages.charger();
            final depot = DepotMemoire();
            final profil = await depot.creerProfil(
              nom: 'Camille',
              avatar: 'chat',
              ageDeclare: age,
            );
            await depot.enregistrerEtat(
              AdaptationDouce.etatInitial(
                profilId: profil.id!,
                activiteId: activite.id,
                palier: Palier.values[age - 4],
              ).copieAvec(niveau: etape),
            );
            final say = SayKit(
              repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
              lecteur: LecteurFactice(),
            );
            await tester.pumpWidget(
              MultiProvider(
                providers: [
                  Provider<DepotProgression>.value(value: depot),
                  Provider<SayKit>.value(value: say),
                  Provider<Reglages>.value(value: reglages),
                ],
                child: MaterialApp(
                  home: Builder(
                    builder: (context) => Scaffold(
                      body: TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => JeuScreen(
                              activite: activite,
                              profil: profil,
                              alea: Random(compact ? 1526 : 47),
                            ),
                          ),
                        ),
                        child: const Text('Ouvrir'),
                      ),
                    ),
                  ),
                ),
              ),
            );
            await tester.tap(find.text('Ouvrir'));
            await tester.pumpAndSettle();
            await commencerGuide(tester);
            JeuController controleur() =>
                tester
                        .widgetList<AnimatedBuilder>(
                          find.byType(AnimatedBuilder),
                        )
                        .firstWhere((w) => w.animation is JeuController)
                        .animation
                    as JeuController;
            final partie = controleur();
            expect(partie.niveau.numero, etape);
            final premiereManche = partie.manche;
            final portrait = tester.view.physicalSize;
            // Changer les contraintes sans recréer la route ni le moteur.
            if (etape == 1 || etape == 8) {
              tester.view.physicalSize = portrait.flipped;
              await tester.pump();
              expect(tester.takeException(), isNull);
              expect(controleur(), same(partie));
              expect(partie.manche, same(premiereManche));
            }
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.inactive,
            );
            await tester.pump();
            expect(partie.enPause, isTrue);
            await tester.pump(const Duration(seconds: 2));
            expect(await depot.evenements(profil.id!), isEmpty);
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.resumed,
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 100));
            expect(partie.enPause, isFalse);
            if (etape == 1 || etape == 8) {
              tester.view.physicalSize = portrait;
              await tester.pump();
              expect(controleur(), same(partie));
              expect(partie.manche, same(premiereManche));
              expect(partie.itemsFaits, 0);
            }
            for (var i = 0; i < partie.itemsTotal; i++) {
              expect(
                partie.itemsFaits,
                i,
                reason: 'la manche précédente doit être réellement terminée',
              );
              final id = partie.manche.id;
              final erreur = await jouerManche(
                tester,
                partie,
                avecErreur: i == 0,
              );
              if (erreur) {
                final bilan = await depot.evenements(profil.id!);
                expect(
                  bilan.singleWhere((e) => e.itemId == id).correctDuPremierCoup,
                  isFalse,
                  reason:
                      'La correction ne doit pas effacer la première erreur de $id',
                );
              }
            }
            expect(partie.fini, isTrue);
            expect(find.byType(FinDePartie), findsOneWidget);
            final etat = await depot.etat(profil.id!, activite.id);
            expect(etat!.partiesJouees, 1);
            final evenements = await depot.evenements(profil.id!);
            expect(evenements, hasLength(partie.itemsTotal));
            expect(
              evenements.map((e) => e.itemId).toSet(),
              hasLength(partie.itemsTotal),
            );
            await toucher(
              tester,
              find.byWidgetPredicate(
                (w) => w is CibleTactile && w.semantique == 'Encore !',
              ),
            );
            await tester.pump();
            await commencerGuide(tester);
            expect(controleur(), isNot(same(partie)));
            expect(controleur().itemsFaits, 0);
            await toucher(tester, find.bySemanticsLabel('Quitter le jeu'));
            await tester.pumpAndSettle();
            expect(find.text('Ouvrir'), findsOneWidget);
            await tester.pumpWidget(const SizedBox());
            await tester.pump(const Duration(seconds: 12));
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
