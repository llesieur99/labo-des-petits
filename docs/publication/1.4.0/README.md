# Labo des Petits · Aperçu de la version 1.4.0 (12)

[Vidéo de présentation sans son, 21 secondes](Labo-1.4.0.mp4) · [Historique](../../../CHANGELOG.md)

Ces visuels présentent la version en préparation. Les captures de l’interface Flutter utilisent un profil fictif et des marges système simulées. Les écrans montrent les choix de jeux. La vidéo les présente successivement, sans prétendre filmer un enfant ou une partie sur appareil.

| Famille | iPhone | iPad |
|---|---|---|
| Langage | [Portrait](famille-langue-appstore-iphone.png) | [Portrait](famille-langue-appstore-ipad.png) |
| Maths | [Portrait](famille-maths-appstore-iphone.png) | [Portrait](famille-maths-appstore-ipad.png) |
| Logique | [Portrait](famille-logique-appstore-iphone.png) | [Portrait](famille-logique-appstore-ipad.png) |
| Découvertes | [Portrait](famille-monde-appstore-iphone.png) | [Portrait](famille-monde-appstore-ipad.png) |
| Émotions | [Portrait](famille-emotions-appstore-iphone.png) | [Portrait](famille-emotions-appstore-ipad.png) |
| Création | [Portrait](famille-creation-appstore-iphone.png) | [Portrait](famille-creation-appstore-ipad.png) |
| Autonomie | [Portrait](famille-autonomie-appstore-iphone.png) | [Portrait](famille-autonomie-appstore-ipad.png) |

## Notes de test

Vérifier les parcours avec des profils fictifs en mode avion. Reprendre un jeu, changer de profil et vérifier que le premier conserve ses collants. Tester le temps de jeu à la sortie et le refus du microphone. Les jeux doivent rester accessibles dans les deux orientations.

Pour une mise à jour depuis la 1.3.0, comparer le niveau, les étoiles et les collants avant et après. Le statut de maîtrise est enregistré après une nouvelle réussite au dernier niveau. Un ancien score seul ne prouve pas ce résultat.

## Recette avec les familles

Pour chaque famille, laisser l’enfant choisir une activité, écouter, essayer, demander de l’aide et revenir à l’accueil. Noter uniquement le jeu, le geste et le point de confusion éventuel. Ne pas recueillir d’enregistrement, de nom ni de donnée de profil. Conserver les observations hors du dépôt public.

## Production et crédits

Les captures se régénèrent depuis la racine du projet avec la commande suivante.

```sh
CAPTURES_FAMILLES=1 flutter test test/navigation/ecrans_adaptatifs_test.dart
```

Les fichiers de travail sont écrits dans `_local/publication/familles-140/`. Vérifier le rendu et les crédits avant toute mise en ligne sur une boutique.

Illustrations [Twemoji](https://github.com/jdecked/twemoji) © Twitter, Inc. et contributeurs, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Police Andika © SIL International, [SIL OFL 1.1](../../../assets/fonts/OFL.txt). [Crédits de l’application](../../../CREDITS.md).
