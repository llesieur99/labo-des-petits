import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeux_enfants/app.dart';
import 'package:jeux_enfants/core/audio/lecteur_audio.dart';
import 'package:jeux_enfants/core/audio/manifeste_audio.dart';
import 'package:jeux_enfants/core/audio/say_kit.dart';
import 'package:jeux_enfants/core/contenu/modele/activite.dart';
import 'package:jeux_enfants/core/micro/mic_kit.dart';
import 'package:jeux_enfants/core/parent/reglages.dart';
import 'package:jeux_enfants/core/progression/depot_memoire.dart';
import 'package:jeux_enfants/features/accueil/accueil_screen.dart';
import 'package:jeux_enfants/features/profil/creation_profil_screen.dart';
import 'package:jeux_enfants/features/shell/shell_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Ajouter un deuxième profil ouvre son accueil une seule fois', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final depot = DepotMemoire();
    final reglages = await Reglages.charger();
    final shell = ShellController(depot: depot, reglages: reglages);
    addTearDown(shell.dispose);
    await shell.initialiser();
    await tester.pumpWidget(
      JeuxEnfantsApp(
        depot: depot,
        reglages: reglages,
        shell: shell,
        micro: MicroFactice(),
        say: SayKit(
          repertoire: RepertoireClips.pourTest(Deck.qc, 'antoine', {}),
          lecteur: LecteurFactice(),
        ),
      ),
    );
    Future<void> creer(String nom) async {
      await tester.enterText(find.byType(TextField), nom);
      await tester.pump();
      final bouton = find.bySemanticsLabel("C'est parti");
      await tester.scrollUntilVisible(
        bouton,
        180,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(bouton);
      await tester.pumpAndSettle();
      expect(shell.profilActif?.nom, nom);
      expect(find.byType(CreationProfilScreen), findsNothing);
      expect(find.byType(AccueilScreen), findsOneWidget);
    }

    await creer('A');
    await tester.tap(find.bySemanticsLabel('Changer de joueur'));
    await tester.pumpAndSettle();
    final ajout = find.bySemanticsLabel('Ajouter un enfant');
    await tester.ensureVisible(ajout);
    await tester.pumpAndSettle();
    await tester.tap(ajout);
    await tester.pumpAndSettle();
    tester.semantics.longPress(find.semantics.byLabel('Accès parent'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    final calcul = tester.widget<Text>(find.textContaining(' = ?')).data!;
    final total = RegExp(
      r'\d+',
    ).allMatches(calcul).map((m) => int.parse(m[0]!)).reduce((a, b) => a + b);
    await tester.enterText(find.byType(TextField), '$total');
    await tester.tap(find.bySemanticsLabel('Valider la réponse'));
    await tester.pumpAndSettle();
    await creer('B');
    expect(shell.profils, hasLength(2));
    expect(
      Navigator.of(tester.element(find.byType(AccueilScreen))).canPop(),
      isFalse,
    );
    await tester.pumpWidget(const SizedBox());
  });
}
