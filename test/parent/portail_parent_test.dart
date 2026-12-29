import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/core/parent/portail_parent.dart';

void main() {
  testWidgets('Le maintien interrompu ne donne pas accès au calcul', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: PortailParent(
          onReussi: () => fail('accès prématuré'),
          onAnnuler: () {},
        ),
      ),
    );
    final bouton = find.byType(MaintienTroisSecondes);
    final geste = await tester.startGesture(tester.getCenter(bouton));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await geste.up();
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(TextField), findsNothing);
    final maintien = await tester.startGesture(tester.getCenter(bouton));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 100));
    await maintien.up();
    await tester.pump();
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets(
    'Accès parent avec grand texte, clavier, erreur et nouvel essai',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      var entrees = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery.withClampedTextScaling(
            minScaleFactor: 2,
            child: PortailParent(onReussi: () => entrees++, onAnnuler: () {}),
          ),
        ),
      );
      Future<void> ouvrirCalcul({bool annuler = false}) async {
        await tester.ensureVisible(find.byType(MaintienTroisSecondes));
        await tester.pump();
        void activer() =>
            tester.semantics.longPress(find.semantics.byLabel('Accès parent'));
        activer();
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        expect(find.byType(TextField), findsNothing);
        if (annuler) activer();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        expect(find.byType(TextField), annuler ? findsNothing : findsOneWidget);
      }

      await ouvrirCalcul(annuler: true);
      await ouvrirCalcul();
      tester.view.viewInsets = const FakeViewPadding(bottom: 260);
      await tester.enterText(find.byType(TextField), '0');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.bySemanticsLabel('Valider la réponse'));
      await tester.pump();
      await tester.tap(find.bySemanticsLabel('Valider la réponse'));
      await tester.pumpAndSettle();
      expect(entrees, 0);
      expect(find.textContaining('bonne réponse'), findsOneWidget);
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      await ouvrirCalcul();
      final calcul = tester.widget<Text>(find.textContaining(' = ?')).data!;
      final total = RegExp(
        r'\d+',
      ).allMatches(calcul).map((m) => int.parse(m[0]!)).reduce((a, b) => a + b);
      await tester.enterText(find.byType(TextField), '$total');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(entrees, 1);
      expect(tester.takeException(), isNull);
    },
  );
}
