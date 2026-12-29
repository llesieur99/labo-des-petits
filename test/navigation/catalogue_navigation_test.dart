import 'dart:convert';
import 'dart:io';
import 'dart:ui' show SemanticsAction;
import 'package:jeux_enfants/theme/libelles.dart';
import '../support/commencer_guide.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/audio/lecteur_audio.dart';
import 'package:jeux_enfants/core/audio/manifeste_audio.dart';
import 'package:jeux_enfants/core/audio/say_kit.dart';
import 'package:jeux_enfants/core/contenu/catalogue.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/depot.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/core/widgets/image_concept.dart';
import 'package:jeux_enfants/core/widgets/cible_tactile.dart';
import 'package:jeux_enfants/core/moteurs/m1_tap_pick/tap_pick.dart';
import 'package:jeux_enfants/features/jeu/jeu_controller.dart';
import 'package:jeux_enfants/features/accueil/accueil_screen.dart';
import 'package:jeux_enfants/features/famille/famille_screen.dart';
import 'package:jeux_enfants/features/jeu/jeu_screen.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:jeux_enfants/theme/theme_enfant.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final manifeste = ManifesteAudio.depuisJson(
    Deck.qc,
    'antoine',
    jsonDecode(File('assets/audio/qc/antoine/manifest.json').readAsStringSync())
        as Map<String, dynamic>,
  );
  for (final activite in catalogueActivites) {
    testWidgets('ouvrir ${activite.id} depuis sa rubrique', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final reglages = await Reglages.charger();
      final depot = DepotMemoire();
      await depot.creerProfil(nom: 'Camille', avatar: 'chat', ageDeclare: 7);
      final shell = ShellController(depot: depot, reglages: reglages);
      await shell.initialiser();
      addTearDown(shell.dispose);
      final lecteur = LecteurFactice();
      final say = SayKit(
        repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {
          'qc/antoine': manifeste,
        }),
        lecteur: lecteur,
      );
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<DepotProgression>.value(value: depot),
            Provider<SayKit>.value(value: say),
            Provider<Reglages>.value(value: reglages),
            ChangeNotifierProvider<ShellController>.value(value: shell),
          ],
          child: MaterialApp(theme: themeEnfant(), home: const AccueilScreen()),
        ),
      );
      await tester.pump();
      final famille = find.byWidgetPredicate(
        (w) =>
            w is CibleTactile &&
            w.semantique == libelleFamille(activite.famille),
      );
      await tester.ensureVisible(famille);
      void verifierBouton(Finder cible, String libelle) {
        final donnees = tester.getSemantics(cible).getSemanticsData();
        expect(donnees.label, libelle);
        expect(donnees.hasAction(SemanticsAction.tap), isTrue);
      }

      await tester.pump();
      verifierBouton(famille, libelleFamille(activite.famille));
      await tester.tap(famille);
      await tester.pumpAndSettle();
      expect(find.byType(FamilleScreen), findsOneWidget);
      final image = find.byWidgetPredicate(
        (w) => w is ImageConcept && w.fichier == activite.illustration,
      );
      await tester.scrollUntilVisible(image, 250);
      final titre = activite.clips
          .firstWhere((c) => c.id == activite.titreCle)
          .texte;
      expect(find.text(titre), findsOneWidget);
      final ecouter = find.byKey(ValueKey('jeu.ecouter.${activite.id}'));
      await tester.ensureVisible(ecouter);
      await tester.pump();
      verifierBouton(ecouter, 'Écouter le titre de $titre');
      await tester.tap(ecouter);
      await tester.pump();
      expect(lecteur.sequencesJouees.last, [
        manifeste.clips[activite.titreCle]!.cheminAsset,
      ]);
      expect(
        find.byType(JeuScreen),
        findsNothing,
        reason: 'écouter garde la rubrique ouverte',
      );
      await tester.ensureVisible(image);
      await tester.pump();
      verifierBouton(
        find.byKey(ValueKey('jeu.ouvrir.${activite.id}')),
        'Jouer à $titre',
      );
      await tester.tap(image);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await commencerGuide(tester);
      expect(
        find.byType(JeuScreen),
        findsOneWidget,
        reason:
            'toucher l’image doit ouvrir le jeu, pas seulement lire son titre',
      );
      expect(
        tester.widget<JeuScreen>(find.byType(JeuScreen)).activite.id,
        activite.id,
      );
      final avant = lecteur.sequencesJouees.length;
      tester.semantics.tap(find.semantics.byLabel('Répéter la consigne'));
      await tester.pump();
      final repetitions = lecteur.sequencesJouees.skip(avant).toList();
      expect(repetitions.first, [
        manifeste.clips['consigne.repete']!.cheminAsset,
      ]);
      expect(repetitions.length, greaterThan(1));
      tester.semantics.tap(find.semantics.byLabel('Montrer le geste'));
      await tester.pump();
      expect(find.byKey(const ValueKey('guide.commencer')), findsOneWidget);
      tester.semantics.tap(find.semantics.byLabel('Revoir le geste'));
      await tester.pump();
      await commencerGuide(tester);
      expect(find.byKey(const ValueKey('guide.commencer')), findsNothing);
      if (activite.id == 'rimes') {
        final controleur =
            tester
                    .widgetList<AnimatedBuilder>(find.byType(AnimatedBuilder))
                    .firstWhere((w) => w.animation is JeuController)
                    .animation
                as JeuController;
        final reponse = lexiquePour(
          Deck.qc,
        )[controleur.manche.bonneOption.concept]!.texte;
        final cible = find.descendant(
          of: find.byType(MoteurTapPick),
          matching: find.byWidgetPredicate(
            (w) => w is CibleTactile && w.semantique == reponse,
          ),
        );
        await tester.ensureVisible(cible);
        await tester.tap(cible);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(
          controleur.itemsFaits,
          1,
          reason: 'une vraie réponse tactile doit faire avancer la partie',
        );
      }
      tester.semantics.tap(find.semantics.byLabel('Quitter le jeu'));
      await tester.pumpAndSettle();
      expect(find.byType(JeuScreen), findsNothing);
      expect(find.byType(FamilleScreen), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
  }
}
