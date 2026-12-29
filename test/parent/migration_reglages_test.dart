import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final micro in [false, true]) {
    test(
      'Réglages 1.3 de deux profils après reprise et relance, micro $micro',
      () async {
        final depot = DepotMemoire();
        final a = await depot.creerProfil(
          nom: 'A',
          avatar: 'chat',
          ageDeclare: 4,
        );
        final b = await depot.creerProfil(
          nom: 'B',
          avatar: 'lapin',
          ageDeclare: 7,
        );
        final idA = a.id!;
        final idB = b.id!;
        var date = DateTime(2026, 12, 5, 16);
        // Clés et unités utilisées par la 1.3.0, y compris le jour sans zéro initial.
        SharedPreferences.setMockInitialValues({
          'deck': 'qc',
          'voix': 'sylvie',
          'microAutorise': micro,
          'respecterSilencieux': true,
          'profilActif': idA,
          'limite.$idA': 15,
          'jour.$idA': '2026-12-5',
          'minutes.$idA': 15,
          'guide.v1.$idA.tracer': true,
          'limite.$idB': 30,
          'jour.$idB': '2026-12-4',
          'minutes.$idB': 30,
          'guide.v1.$idB.toucher': true,
        });

        Future<ShellController> relancer() async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.reload();
          final reglages = Reglages(prefs, horloge: () => date);
          final shell = ShellController(depot: depot, reglages: reglages);
          addTearDown(shell.dispose);
          await shell.initialiser();
          expect(shell.profilActif, isNull);
          expect(reglages.deck, Deck.qc);
          expect(reglages.voix, 'sylvie');
          expect(reglages.microAutorise, micro);
          expect(reglages.respecterSilencieux, isTrue);
          expect(reglages.guideVu(idA, 'tracer'), isTrue);
          expect(reglages.guideVu(idB, 'tracer'), isFalse);
          expect(reglages.guideVu(idB, 'toucher'), isTrue);
          expect(reglages.dernierJeu(idA), isNull);
          return shell;
        }

        final initial = await relancer();
        expect(initial.peutJouer(a), isFalse);
        expect(initial.minutesRestantes(b), 30);
        await initial.choisirProfil(b);
        await initial.reglages.ajouterTemps(idB, const Duration(seconds: 25));
        await initial.reglages.prolonger(idA);
        await initial.reglages.ajouterTemps(idA, const Duration(seconds: 45));
        final reprise = await relancer();
        expect(
          reprise.reglages.tempsRestant(idA),
          const Duration(minutes: 4, seconds: 15),
        );
        expect(
          reprise.reglages.tempsRestant(idB),
          const Duration(minutes: 29, seconds: 35),
        );
        await reprise.reglages.remettreTempsAZero(idA);
        final reset = await relancer();
        expect(reset.minutesRestantes(a), 15);
        expect(reset.reglages.tempsJoue(idB), const Duration(seconds: 25));
        date = date.add(const Duration(days: 1));
        final demain = await relancer();
        expect(demain.minutesRestantes(a), 15);
        expect(demain.minutesRestantes(b), 30);
      },
    );
  }
}
