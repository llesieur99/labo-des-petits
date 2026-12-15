import '../support/commencer_guide.dart';
import 'package:jeux_enfants/features/shell/portail_app.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/audio/lecteur_audio.dart';
import 'package:jeux_enfants/core/audio/manifeste_audio.dart';
import 'package:jeux_enfants/core/audio/say_kit.dart';
import 'package:jeux_enfants/core/contenu/activites/langue/rimes_data.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/depot.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/features/jeu/jeu_controller.dart';
import 'package:jeux_enfants/features/jeu/jeu_screen.dart';
import 'package:jeux_enfants/features/jeu/fin_de_partie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('fermer l’écran libère la partie et son rappel automatique', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final reglages = await Reglages.charger();
    final depot = DepotMemoire();
    final profil = await depot.creerProfil(
      nom: 'Test',
      avatar: 'chat',
      ageDeclare: 4,
    );
    var heure = DateTime(2026, 12, 15, 12);
    final lecteur = LecteurAvecArrets();
    final say = SayKit(
      repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
      lecteur: lecteur,
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<DepotProgression>.value(value: depot),
          Provider<SayKit>.value(value: say),
          Provider<Reglages>.value(value: reglages),
        ],
        child: MaterialApp(
          home: JeuScreen(
            maintenant: () => heure,
            activite: activiteRimes,
            profil: profil,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await commencerGuide(tester);
    final animation = tester
        .widgetList<AnimatedBuilder>(find.byType(AnimatedBuilder))
        .firstWhere((w) => w.animation is JeuController);
    final controleur = animation.animation as JeuController;
    final avant = lecteur.sequencesJouees.length;
    heure = heure.add(const Duration(seconds: 50));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
    await controleur.repeterConsigne();
    await controleur.dire('retour.fin.1');
    await controleur.jouerSon('assets/audio/neutre/sons/tambour.wav');
    expect(lecteur.sequencesJouees.length, avant);
    expect(lecteur.arrets, 1);
    expect(reglages.tempsJoue(profil.id!).inSeconds, 50);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'la limite ferme le jeu, empêche de relancer et survit à la réouverture',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final r = await Reglages.charger();
      final depot = DepotMemoire();
      final profil = await depot.creerProfil(
        nom: 'Test',
        avatar: 'chat',
        ageDeclare: 4,
      );
      final id = profil.id!;
      await r.setLimiteMinutes(id, 15);
      await r.ajouterMinutes(id, 14);
      final say = SayKit(
        repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
        lecteur: LecteurFactice(),
      );
      final nav = GlobalKey<NavigatorState>();
      var heure = DateTime(2026, 12, 15, 12);
      Future<void> monter() async {
        final shell = ShellController(
          depot: depot,
          reglages: await Reglages.charger(),
        );
        await shell.initialiser();
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<DepotProgression>.value(value: depot),
              Provider<Reglages>.value(value: r),
              Provider<SayKit>.value(value: say),
              ChangeNotifierProvider.value(value: shell),
            ],
            child: MaterialApp(navigatorKey: nav, home: const PortailApp()),
          ),
        );
        await tester.pumpAndSettle();
      }

      void ouvrir() {
        nav.currentState!.push(
          MaterialPageRoute<void>(
            builder: (_) => JeuScreen(
              activite: activiteRimes,
              profil: profil,
              maintenant: () => heure,
            ),
          ),
        );
      }

      await monter();
      ouvrir();
      await tester.pumpAndSettle();
      await commencerGuide(tester);
      heure = heure.add(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(find.text('La pause approche…'), findsOneWidget);
      heure = heure.add(const Duration(seconds: 59));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.byType(EcranBonneJournee), findsOneWidget);
      expect(find.byType(JeuScreen), findsNothing);
      ouvrir();
      await tester.pumpAndSettle();
      expect(find.byType(JeuScreen), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await monter();
      expect(find.byType(EcranBonneJournee), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );
  for (final limite in [false, true]) {
    testWidgets(
      limite
          ? 'le rejeu est bloqué après 12 + 3 minutes sur 15'
          : 'le temps est compté une seule fois et un double rejeu reste unique',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final reglages = await Reglages.charger();
        final depot = DepotMemoire();
        final profil = await depot.creerProfil(
          nom: 'Test',
          avatar: 'chat',
          ageDeclare: 4,
        );
        final say = SayKit(
          repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
          lecteur: LecteurFactice(),
        );
        var heure = DateTime(2026, 10, 16, 12);
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<DepotProgression>.value(value: depot),
              Provider<SayKit>.value(value: say),
              Provider<Reglages>.value(value: reglages),
            ],
            child: MaterialApp(
              home: JeuScreen(
                activite: activiteRimes,
                profil: profil,
                maintenant: () => heure,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await commencerGuide(tester);
        JeuController controleur() =>
            tester
                    .widgetList<AnimatedBuilder>(find.byType(AnimatedBuilder))
                    .firstWhere((w) => w.animation is JeuController)
                    .animation
                as JeuController;
        final ancien = controleur();
        if (limite) {
          await reglages.setLimiteMinutes(profil.id!, 15);
          await reglages.ajouterMinutes(profil.id!, 12);
        }
        heure = heure.add(Duration(minutes: limite ? 2 : 3));
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        await tester.pump();
        heure = heure.add(const Duration(minutes: 30));
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();
        for (var i = 0; i < ancien.itemsTotal; i++) {
          ancien.itemReussi();
          if (limite && i == ancien.itemsTotal - 1) {
            heure = heure.add(const Duration(minutes: 1));
          }
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          await tester.pump();
        }
        await tester.pumpAndSettle();
        await commencerGuide(tester);
        if (limite) {
          expect(reglages.minutesAujourdhui(profil.id!), 15);
          await tester.ensureVisible(find.text('Encore !'));
          await tester.tap(find.text('Encore !'));
          await tester.pumpAndSettle();
          expect(find.byType(FinDePartie), findsOneWidget);
          expect(controleur(), same(ancien));
          return;
        }
        expect(reglages.minutesAujourdhui(profil.id!), 3);
        final fin = tester.widget<FinDePartie>(find.byType(FinDePartie));
        tester.element(find.byType(JeuScreen)).markNeedsBuild();
        await tester.pump();
        await tester.pump();
        expect(reglages.minutesAujourdhui(profil.id!), 3);
        fin.onRejouer();
        fin.onRejouer();
        await tester.pumpAndSettle();
        await commencerGuide(tester);
        expect(controleur(), isNot(same(ancien)));
        expect(controleur().itemsFaits, 0);
        expect(reglages.minutesAujourdhui(profil.id!), 3);
        await tester.pumpWidget(const SizedBox());
        expect(tester.takeException(), isNull);
      },
    );
  }
}

class LecteurAvecArrets extends LecteurFactice {
  int arrets = 0;

  @override
  Future<void> stopper() async {
    arrets++;
  }
}
