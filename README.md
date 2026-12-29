<p align="center">
  <img src="assets/identite/ludiballon.png" width="108" alt="">
</p>

<h1 align="center">Labo des Petits</h1>

<p align="center">
  <strong>48 jeux en français québécois pour les enfants de 4 à 7 ans</strong><br>
  Gratuit · Hors ligne · Sans publicité · Sans achats intégrés
</p>

<p align="center">
  <a href="https://apps.apple.com/ca/app/labo-des-petits/id6823805357"><img src="docs/publication/presentation/app-store-fr-ca.svg" width="177" alt="Télécharger Labo des Petits dans l’App Store"></a><br>
  <a href="https://apps.apple.com/ca/app/labo-des-petits/id6823805357">Télécharger gratuitement sur iPhone et iPad</a>
</p>

<p align="center">
  <a href="docs/publication/presentation/captures/accueil-appstore-iphone.png"><img src="docs/publication/presentation/captures/accueil-appstore-iphone.png" width="23%" alt="Accueil et sept familles de jeux"></a>
  <a href="docs/publication/presentation/captures/langage-appstore-iphone.png"><img src="docs/publication/presentation/captures/langage-appstore-iphone.png" width="23%" alt="Choix des jeux de langage et progression"></a>
  <a href="docs/publication/presentation/captures/rimes-appstore-iphone.png"><img src="docs/publication/presentation/captures/rimes-appstore-iphone.png" width="23%" alt="Une manche de La chasse aux rimes"></a>
  <a href="docs/publication/presentation/captures/collants-appstore-iphone.png"><img src="docs/publication/presentation/captures/collants-appstore-iphone.png" width="23%" alt="Collection de collants"></a>
</p>

<p align="center"><em>De l’accueil aux premiers collants, en passant par La chasse aux rimes. Touchez une capture pour l’agrandir.</em></p>

<details>
<summary>Voir les quatre captures sur iPad</summary>

<p align="center">
  <a href="docs/publication/presentation/captures/accueil-appstore-ipad.png"><img src="docs/publication/presentation/captures/accueil-appstore-ipad.png" width="23%" alt="Accueil et sept familles de jeux"></a>
  <a href="docs/publication/presentation/captures/langage-appstore-ipad.png"><img src="docs/publication/presentation/captures/langage-appstore-ipad.png" width="23%" alt="Choix des jeux de langage et progression"></a>
  <a href="docs/publication/presentation/captures/rimes-appstore-ipad.png"><img src="docs/publication/presentation/captures/rimes-appstore-ipad.png" width="23%" alt="Une manche de La chasse aux rimes"></a>
  <a href="docs/publication/presentation/captures/collants-appstore-ipad.png"><img src="docs/publication/presentation/captures/collants-appstore-ipad.png" width="23%" alt="Collection de collants"></a>
</p>

</details>

## Quel mot rime avec « chapeau » ?

Dans **La chasse aux rimes**, l’enfant écoute un mot, observe les images et touche
celle qui rime avec lui. Il peut réécouter la consigne et revoir le geste à son
rythme, même s’il ne sait pas encore lire.

Les **sept familles de jeux** lui proposent aussi de compter, de remettre une
histoire en ordre, de découvrir le monde, de reconnaître des émotions, de créer
en musique et de s’exercer aux gestes du quotidien.

Chaque jeu propose **huit niveaux par âge**. Sur la carte du jeu, l’enfant voit
les collants qu’il a déjà gagnés et ceux qu’il lui reste à découvrir. Chaque
profil garde sa propre progression.

Chaque jeu offre quatre collants. Le drapeau récompense la première partie terminée, l’étoile une partie à deux étoiles ou plus, la coupe une partie sans erreur et le cœur cinq parties terminées. Les quatre collants peuvent être gagnés avant le niveau 8.

## Installer Labo des Petits

Il faut un iPhone sous iOS 17 ou une version ultérieure, ou un iPad sous iPadOS 17 ou une version ultérieure.

<p align="center">
  <a href="https://apps.apple.com/ca/app/labo-des-petits/id6823805357"><img src="docs/publication/presentation/qr-app-store.png" width="164" height="164" alt="Code QR vers la fiche canadienne de Labo des Petits sur l’App Store"></a>
</p>

Scannez le code QR avec l’appareil photo de votre iPhone ou iPad, ou ouvrez
[la fiche App Store](https://apps.apple.com/ca/app/labo-des-petits/id6823805357)
et touchez **Obtenir**. Une fois l’application installée, les 48 jeux et leurs
consignes audio fonctionnent sans connexion Internet.

## Pour les parents

- **Sans compte ni suivi.** Les profils, les collants et le temps de jeu restent sur l’appareil.
- **Micro facultatif.** Un adulte peut l’activer pour permettre à l’enfant de se réécouter. Les enregistrements sont temporaires et restent sur l’appareil.
- **Espace parent protégé.** Consultez le temps de jeu, ajustez les réglages et explorez les 48 fiches d’accompagnement.
- **Soutien.** Un adulte peut préparer un brouillon dans son application de courriel. Aucun message n’est envoyé automatiquement.

Les captures montrent les écrans de l’application avec un profil et une progression fictifs.

[Site officiel](https://le-sieur.ca/jeux-enfants/) · [Soutien](https://le-sieur.ca/jeux-enfants/soutien.html) · [Confidentialité](https://le-sieur.ca/jeux-enfants/confidentialite.html) · [support@le-sieur.ca](mailto:support@le-sieur.ca)

---

## Suivre les améliorations

La version 1.4.0 est en préparation. [Voir les nouveautés](CHANGELOG.md) · [Aperçu vidéo et captures des sept familles](docs/publication/1.4.0/README.md)

[Signaler un problème public sans donnée personnelle](https://github.com/llesieur99/labo-des-petits/issues/new/choose) · [Contacter le soutien en privé](https://le-sieur.ca/jeux-enfants/soutien.html)

[Plan 1.4.0 en dix phases](docs/PLAN-1.4.0.md) · [Avancement sur GitHub](https://github.com/llesieur99/labo-des-petits/milestone/1)

## Compiler l’application

| Outil | Version |
|---|---|
| Flutter / Dart | 3.44.9 / 3.12 |
| iOS | 17.0 minimum, Xcode sur macOS |
| Android | minSdk 24, compileSdk et targetSdk 36, JDK 17 ou plus |
| Python | 3.10 ou plus pour les outils audio |

```sh
git clone https://github.com/llesieur99/labo-des-petits.git
cd labo-des-petits
flutter pub get
flutter run
```

La signature pour un appareil iOS nécessite votre propre équipe Apple et
vos profils locaux. Les clés de signature et les identifiants de publication
ne sont pas fournis. Voir [Compilation et distribution](docs/PUBLICATION.md).

### Vérifier le projet

```sh
flutter analyze
flutter test
tools/verif.sh
python3 tools/verif_publication.py
```

La vérification complète contrôle l’analyse, les tests, l’export du contenu,
la cohérence audio et la taille des ressources. Les voix embarquées permettent
de compiler l’application sans compte de fournisseur de synthèse vocale.

### Organisation du code

- `lib/core/contenu/` : catalogue et contenu déclaratif des 48 jeux.
- `lib/core/moteurs/` : interactions réutilisables et aides gestuelles.
- `lib/core/audio/` : lecture des consignes et gestion des voix.
- `lib/core/progression/` : profils et progression locale.
- `lib/features/` : écrans de jeu et espace parent.
- `test/` : tests du contenu, des moteurs, des écrans et de la progression.
- `docs/CONTENU.md` et `docs/AUDIO.md` : guides techniques.
- `docs/publication/presentation/` : visuels de présentation avec données fictives.

## Contribution et crédits

Les modifications doivent améliorer les activités existantes, préserver le
fonctionnement hors ligne et passer les vérifications. Voir [AGENTS.md](AGENTS.md)
et [WORKFLOW-GITHUB.md](WORKFLOW-GITHUB.md).

Le code est consultable publiquement. Aucune licence générale de réutilisation
n’est accordée dans ce dépôt. Les illustrations et les polices conservent leurs
licences respectives, détaillées dans [CREDITS.md](CREDITS.md).

## Reprise documentaire

[État et limites de vérification au 24 novembre 2026](docs/ETAT-REPRISE-2026-11-24.md).
