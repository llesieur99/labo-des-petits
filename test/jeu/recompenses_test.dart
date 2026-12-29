import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/progression/modele.dart';
import 'package:jeux_enfants/features/jeu/fin_de_partie.dart';

void main() {
  for (final reduire in [false, true]) {
    testWidgets(
      'récompenses visibles et retour immédiat, mouvement réduit $reduire',
      (tester) async {
        var retours = 0;
        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(disableAnimations: reduire),
              child: Scaffold(
                body: FinDePartie(
                  resume: const ResumePartie(items: 5, reussisDuPremierCoup: 4),
                  nouveauSommet: true,
                  nouveauxCollants: 1,
                  onRetour: () => retours++,
                  onRejouer: () {},
                ),
              ),
            ),
          ),
        );
        expect(find.text('Dernier niveau réussi !'), findsOneWidget);
        expect(find.text('Un nouveau collant !'), findsOneWidget);
        final transitions = find.descendant(
          of: find.byType(FinDePartie),
          matching: find.byWidgetPredicate(
            (w) => w is ScaleTransition && w.child is Icon,
          ),
        );
        final animations = tester
            .widgetList<ScaleTransition>(transitions)
            .map((w) => w.scale)
            .toList();
        expect(animations, hasLength(4));
        expect(animations.every((e) => e.value == 1), reduire);
        await tester.ensureVisible(find.text('Retour'));
        await tester.tap(find.text('Retour'));
        expect(retours, 1);
        await tester.pump(const Duration(milliseconds: 950));
        expect(animations.every((e) => e.value == 1), true);
      },
    );
  }
}
