# Labo des Petits 1.4.0 · Suivi des essais réels

Le [plan](../../PLAN-1.4.0.md) distingue les améliorations des jeux, les observations en famille et les essais sur appareil. La fermeture d’un ticket de jeu ne confirme ni un essai familial ni une autorisation de diffusion.

## Essais en famille

Aucun retour familial reçu pour la version 1.4.0. Les observations ci-dessous restent à faire. Laisser l’enfant choisir une carte sans lui indiquer où toucher. Observer la première tentative, puis proposer de réécouter la consigne ou de revoir le geste si nécessaire. Arrêter à sa demande. Répartir les essais sur plusieurs séances.

| Jeux concernés | Point à observer | État |
|---|---|---|
| [Langue · 6](https://github.com/llesieur99/labo-des-petits/issues/9) | L’enfant reconnaît-il les deux mots qui riment et sait-il reprendre la lettre après avoir levé le doigt ? | À observer |
| [Mathématiques · 8](https://github.com/llesieur99/labo-des-petits/issues/10) | Repère-t-il la part en trop et les paires d’objets sans explication supplémentaire ? | À observer |
| [Logique · 7](https://github.com/llesieur99/labo-des-petits/issues/11) | Après une erreur, retrouve-t-il le chemin ou le prochain bloc à modifier ? | À observer |
| [Monde et sciences · 9](https://github.com/llesieur99/labo-des-petits/issues/12) | Identifie-t-il l’indice météo et distingue-t-il les ombres sur un petit écran ? | À observer |
| [Émotions · 4](https://github.com/llesieur99/labo-des-petits/issues/13) | Sait-il à qui est le tour et quand ralentir son geste ? | À observer |
| [Création · 7](https://github.com/llesieur99/labo-des-petits/issues/14) | Retrouve-t-il les couleurs, annule-t-il un trait et sait-il rejouer la scène ? | À observer |
| [Autonomie · 7](https://github.com/llesieur99/labo-des-petits/issues/15) | Les emplacements et l’ordre des images restent-ils compréhensibles en paysage ? | À observer |

Pour chaque jeu essayé, noter en privé le jeu, le geste, le résultat (autonome, après démonstration, avec aide ou non terminé) et la difficulté éventuelle. Ne recueillir ni nom, ni photo, ni enregistrement, ni identifiant. Ne pas extrapoler une observation à une rubrique entière. Reporter uniquement un défaut reproductible avec des données fictives dans GitHub.

## Appareils physiques

[Navigation et VoiceOver](https://github.com/llesieur99/labo-des-petits/issues/6) · [Validation iOS](https://github.com/llesieur99/labo-des-petits/issues/18)

La copie de développement 1.4.0 (14) a été relue dans la liste des applications de chaque appareil après installation. Sur iPhone 15 Pro (iOS 27.3), elle remplace la 1.3.0 (11) sans désinstallation. Sur iPad Pro 11 pouces M4 (iPadOS 27.2), elle a été installée sur un appareil où l’application était absente. Après déverrouillage et ouverture manuelle, deux contrôles successifs ont confirmé le processus de l’application sur chaque appareil. Le propriétaire confirme la conservation des profils, niveaux et collants sur iPhone avec la compilation 14. Sur iPad, la création du premier profil reste incertaine. Le propriétaire ne se rappelle pas avoir validé le formulaire.

La compilation 15 a remplacé la 14 sur les deux appareils sans désinstallation. Le lancement et la version ont été vérifiés. Une rotation pilotée depuis le Mac a conservé le même processus et les repères de l’écran initial sur chaque appareil. Sur iPhone, l’accueil est passé du portrait au paysage et de nouveau au portrait. Sur iPad, le formulaire de création est passé du paysage au portrait et de nouveau au paysage. Ces essais ne couvrent pas une rotation en pleine partie. La présence du formulaire sur iPad ne permet pas de conclure à une perte de données.

Sur la compilation 16, un test Xcode sur chaque appareil a ouvert La graine, tourné l’écran, envoyé l’application en arrière-plan puis vérifié au retour la présence des mêmes choix et des commandes Répéter et Quitter. La rubrique Langage a aussi été parcourue par ses commandes accessibles. Écouter le titre a laissé la rubrique ouverte et Jouer a lancé La bouche à sons. Le bouton « J’ai essayé » était accessible sans micro, y compris après réouverture de la démonstration. Aucune permission de l’appareil n’a été modifiée pour ce test.

### Compilation 17

- **iPad** — Le profil fictif créé avec la compilation 16 a été retrouvé à l’accueil. Dans La bouche à sons, le compteur de la carte a été vérifié à trois collants, puis à quatre après cinq parties selon le bilan parent. Les deux valeurs ont été relues après fermeture complète et relance. Le parcours de rotation et de reprise de La graine a également été rejoué.
- **iPhone** — La version installée a été vérifiée après déverrouillage. La rotation et la reprise de La graine ont conservé les mêmes choix et les commandes de répétition et de sortie. L’audit Xcode des zones tactiles, descriptions, textes coupés et attributs d’accessibilité n’a signalé aucune anomalie sur les écrans testés (accueil, Langage, La bouche à sons et démonstration).
- **Taille du texte sur iPad** — L’audit Xcode Dynamic Type et texte coupé n’a signalé aucune anomalie sur l’accueil, dans Langage avant et après défilement, dans La bouche à sons et dans son guide. Les tests Flutter à 200 % restent distincts de cet audit.
- **Défilement sur iPad** — Dans Langage, la dernière commande audio présentait seulement 18 points de hauteur visible au bord de l’écran. Après défilement, elle mesurait 80 points et l’alerte disparaissait. Les douze boutons de lancement et d’écoute ont chacun été mesurés à au moins 80 points une fois visibles. Un défilement explicite peut être nécessaire pour atteindre la dernière rangée.
- **VoiceOver** — Le service de test de Xcode a vérifié sur iPhone et iPad les douze annonces de lancement et d’écoute des six jeux de Langage, les quatre commandes de La bouche à sons et les deux commandes de sa démonstration. Sur iPhone, le test a attendu la fin du défilement avant de toucher la carte. Sur chaque appareil, VoiceOver a aussi annoncé les repères de ligne et de colonne de peinture, une tache du papillon, « Suivre le tracé » et les deux personnages du théâtre. Ces annonces ne démontrent pas la réalisation de chaque geste avec VoiceOver. Les tests ont rétabli l’état initial du lecteur d’écran.
- **Son** — Les 990 clips vocaux et les huit sons de la copie de développement ont été décodés sur le Mac. L’écoute en mode avion reste à confirmer sur les appareils. La commande « J’ai essayé » a été vérifiée sans solliciter la permission du microphone.

### Contrôles parentaux sur la compilation 17

Sur les deux appareils, un appui d’une seconde a laissé le portail verrouillé. Après le maintien complet, une réponse incorrecte a affiché le message d’erreur et rétabli le verrou. Un nouvel essai correct a ouvert le bilan. Le retour a ramené à l’accueil.

Sur iPad, le profil fictif a été sélectionné à nouveau depuis le choix des joueurs. La limite quotidienne de 15 minutes a interrompu Le chemin du doigt. Le bilan affichait 15 minutes sur 15. Après une prolongation, il indiquait 15 minutes sur 20 et l’accueil était de nouveau accessible. La limite initiale « illimité » a été rétablie puis vérifiée en rouvrant le bilan. Aucun réglage de profil personnel n’a été modifié.

### Vérifications du son à effectuer sur place

Effectuer les essais sur chaque appareil avec un adulte. Noter seulement le modèle, le système, la compilation et le résultat. Ne joindre aucun enregistrement ni renseignement sur un enfant.

1. **Hors ligne** — Fermer l’application, activer le mode avion et couper le Wi-Fi. Relancer l’application, ouvrir Langage puis La bouche à sons. Vérifier que le titre, la consigne et sa répétition sont audibles. Essayer aussi le tambour dans Le rythme des pas.
2. **Refus du micro** — Dans l’espace parent, choisir « Continuer » sous « Le micro » puis refuser la demande du système. Vérifier le message et terminer une partie avec « J’ai essayé ». Si le système a déjà reçu une réponse, vérifier l’autorisation dans les réglages de confidentialité de l’appareil.
3. **Réécoute** — Autoriser le microphone pour l’application dans les réglages système, puis l’activer dans l’espace parent. Dans La bouche à sons, un adulte utilise « Écoute-toi » et prononce une courte phrase neutre. Vérifier que la réécoute est audible et que la partie continue.
4. **Fin** — Rétablir les réglages initiaux du micro, du mode avion et du Wi-Fi. Ne pas désinstaller l’application pour faire réapparaître une demande de permission.

### État des essais physiques

Consigner le modèle, la version du système, la version et le numéro de compilation testés. Pour une installation neuve, utiliser un appareil de test sans données à préserver. Pour une mise à jour, garder l’installation précédente et comparer les résultats avant et après. Ne jamais désinstaller une copie personnelle pour simuler une première ouverture.

| Contrôle | iPhone | iPad |
|---|---|---|
| Installation neuve, formulaire et création du premier profil | À faire sur appareil de test | Installation (14), création (16) et réouverture (17) confirmées |
| Mise à jour depuis 1.3.0, niveaux, étoiles, collants et réglages conservés | Profils, niveaux et collants confirmés (14), réglages à vérifier | À faire sur appareil de test |
| Mode avion dès le lancement, voix et sons, répétition de la consigne | À faire | À faire |
| Micro désactivé par le parent, puis refusé par le système, jeu possible dans les deux cas | Commande sans micro (17), refus système à tester | Commande sans micro (17), refus système à tester |
| Micro autorisé, essai par un adulte, réécoute et fin de séance | À faire | À faire |
| Rotation pendant une manche, texte agrandi, titre long, commandes atteignables | Rotation en manche (17), grand texte à vérifier | Rotation et audit du texte sur quatre écrans (17) |
| Pause et reprise, accès parent après erreur | Confirmés (17) | Confirmés (17) |
| Limite atteinte et prolongation | À tester sur profil fictif | Confirmées (17), mode illimité rétabli |
| Choix des joueurs | À tester | Retour au même profil confirmé (17), passage entre deux profils à tester |
| VoiceOver, choix et écoute distincts, guide, retour, tracé, zones de peinture, déplacements au théâtre | Annonces vérifiées (17), gestes à tester | Annonces vérifiées (17), gestes à tester |

Rétablir les réglages d’origine après les essais. Les résultats de simulation et les tests automatisés sont consignés dans le ticket 18. Ils ne remplissent aucune case de ce tableau. La diffusion TestFlight et la soumission à l’App Store font chacune l’objet d’une décision distincte.
