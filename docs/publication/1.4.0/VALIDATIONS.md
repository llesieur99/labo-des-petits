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

Sur iPad, le profil fictif créé avec la compilation 16 a été retrouvé à l’accueil après installation de la 17. L’audit automatisé d’Apple ne signale plus de zone de défilement sans description dans Langage. Une alerte de taille de cible en bordure de la liste disparaît après défilement. Les contrôles de libellés ne prouvent pas la qualité de la lecture avec VoiceOver.

Consigner le modèle, la version du système, la version et le numéro de compilation testés. Pour une installation neuve, utiliser un appareil de test sans données à préserver. Pour une mise à jour, garder l’installation précédente et comparer les résultats avant et après. Ne jamais désinstaller une copie personnelle pour simuler une première ouverture.

| Contrôle | iPhone | iPad |
|---|---|---|
| Installation neuve, formulaire et création du premier profil | À faire sur appareil de test | Installation (14), création (16) et réouverture (17) confirmées |
| Mise à jour depuis 1.3.0, niveaux, étoiles, collants et réglages conservés | Profils, niveaux et collants confirmés (14), réglages à vérifier | À faire sur appareil de test |
| Mode avion dès le lancement, voix et sons, répétition de la consigne | À faire | À faire |
| Micro désactivé par le parent, puis refusé par le système, jeu possible dans les deux cas | Commande sans micro (16), refus système à tester | Commande sans micro (16), refus système à tester |
| Micro autorisé, essai par un adulte, réécoute et fin de séance | À faire | À faire |
| Rotation pendant une manche, texte agrandi, titre long, commandes atteignables | Rotation en manche (16), grand texte à vérifier | Rotation en manche (16), grand texte à vérifier |
| Pause, reprise, limite atteinte, prolongation et changement de joueur | Pause et reprise (16), limites et profils à tester | Pause et reprise (16), limites et profils à tester |
| VoiceOver, choix et écoute distincts, guide, retour, tracé, zones de peinture, déplacements au théâtre | À faire | À faire |

Rétablir les réglages d’origine après les essais. Les résultats de simulation et les tests automatisés sont consignés dans le ticket 18. Ils ne remplissent aucune case de ce tableau. La diffusion TestFlight et la soumission à l’App Store font chacune l’objet d’une décision distincte.
