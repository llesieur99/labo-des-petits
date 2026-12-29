import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/widgets/grille_cartes.dart';
import 'package:jeux_enfants/core/widgets/cible_tactile.dart';
import 'package:flutter/semantics.dart';

void main() {
  testWidgets('La grille expose un nom et des cartes indépendantes', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GrilleCartes(
            libelle: 'Jeux de langage',
            enfants: [
              for (var i = 0; i < 24; i++)
                CibleTactile(
                  semantique: 'Carte $i',
                  onTap: () {},
                  child: const SizedBox(height: 130),
                ),
            ],
          ),
        ),
      ),
    );
    final node = tester.getSemantics(find.bySemanticsLabel('Jeux de langage'));

    expect(node.getSemanticsData().label, 'Jeux de langage');
    expect(node.getSemanticsData().hasAction(SemanticsAction.scrollUp), isTrue);
    expect(find.bySemanticsLabel('Carte 0'), findsOneWidget);
    final liste = find.semantics.byLabel('Jeux de langage');
    tester.semantics.scrollUp(scrollable: liste);
    await tester.pumpAndSettle();
    expect(node.scrollPosition, greaterThan(0));
    tester.semantics.scrollDown(scrollable: liste);
    await tester.pumpAndSettle();
    expect(node.scrollPosition, 0);
    expect(
      node.getSemanticsData().hasAction(SemanticsAction.scrollDown),
      isFalse,
    );
    await tester.ensureVisible(
      find.byWidgetPredicate(
        (w) => w is CibleTactile && w.semantique == 'Carte 23',
      ),
    );
    await tester.pumpAndSettle();
    expect(node.scrollPosition, node.scrollExtentMax);
    expect(
      node.getSemanticsData().hasAction(SemanticsAction.scrollUp),
      isFalse,
    );
  });
}
