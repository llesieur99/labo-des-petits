# Labo des Petits · Plan d’amélioration 1.4.0

[Avancement du jalon](https://github.com/llesieur99/labo-des-petits/milestone/1) · [Travaux ouverts](https://github.com/llesieur99/labo-des-petits/issues?q=is%3Aissue+is%3Aopen+milestone%3A%221.4.0+%E2%80%94+Am%C3%A9lioration+des+48+jeux%22) · [Code audité au 15 décembre 2026](https://github.com/llesieur99/labo-des-petits/tree/fea0e44)

**Objectif** — Un enfant peut choisir un jeu, comprendre le geste, terminer une partie
et retrouver ses collants. Chaque parent peut se fier au temps affiché et à la
séparation des profils. Les 48 activités restent jouables hors ligne, sans
publicité, sans compte, sans suivi et sans microphone obligatoire.

**Commencer par les tickets 1 et 2** pour protéger les réglages familiaux.
Les tickets 3 et 4 peuvent avancer en parallèle. La version 1.4.0 est une cible
de travail sans date de sortie annoncée.

## Comment suivre l’avancement

- Le jalon GitHub donne le nombre de tickets fermés sur 19. Il ne mesure pas le temps de travail restant.
- Les tickets 9 à 15 suivent les 48 propositions pédagogiques, une case par jeu. Un même jeu peut aussi avoir un défaut d’affichage dans les tickets 3 ou 4.
- À la prise en charge, s’assigner le ticket. En cas de blocage, préciser la dépendance et la prochaine action. Les prérequis du tableau désignent des phases.
- Cocher chaque point après vérification. Relier le changement et fournir les résultats de test avant fermeture. Si une proposition est déjà satisfaite, documenter la preuve. Si elle est écartée, consigner la décision.
- En cas de régression, rouvrir le ticket et ajouter le cas reproductible. Ne joindre aucune donnée réelle d’enfant ni aucun journal privé.

**P0** désigne les corrections prioritaires, **P1** les améliorations de fond et la validation, **P2** les finitions et supports. Tous les lots font partie du suivi.

## Les dix phases

| Phase | Priorité | Ticket et critères de réussite | Après les phases |
|---|---|---|---|
| 01 | P0 | [#1 · Respecter le temps quotidien et le rejeu](https://github.com/llesieur99/labo-des-petits/issues/1) | — |
| 01 | P0 | [#2 · Isoler les profils après suppression](https://github.com/llesieur99/labo-des-petits/issues/2) | — |
| 02 | P0 | [#3 · Corriger les débordements des zones de dépôt](https://github.com/llesieur99/labo-des-petits/issues/3) | — |
| 02 | P0 | [#4 · Rendre les commandes accessibles en paysage](https://github.com/llesieur99/labo-des-petits/issues/4) | — |
| 03 | P1 | [#5 · Présenter la progression et les réglages aux parents](https://github.com/llesieur99/labo-des-petits/issues/5) | 01 |
| 04 | P1 | [#6 · Faciliter les gestes et la navigation](https://github.com/llesieur99/labo-des-petits/issues/6) | 02 |
| 05 | P1 | [#7 · Clarifier les collants et la maîtrise](https://github.com/llesieur99/labo-des-petits/issues/7) | 03,04 |
| 06 | P1 | [#8 · Adapter les aides aux difficultés](https://github.com/llesieur99/labo-des-petits/issues/8) | 04 |
| 07 | P1 | [#9 · Langue française · 6 jeux](https://github.com/llesieur99/labo-des-petits/issues/9) | 04,06 |
| 07 | P1 | [#10 · Mathématiques · 8 jeux](https://github.com/llesieur99/labo-des-petits/issues/10) | 04,06 |
| 07 | P1 | [#11 · Logique et attention · 7 jeux](https://github.com/llesieur99/labo-des-petits/issues/11) | 04,06 |
| 07 | P1 | [#12 · Monde et sciences · 9 jeux](https://github.com/llesieur99/labo-des-petits/issues/12) | 04,06 |
| 07 | P1 | [#13 · Émotions et vie avec les autres · 4 jeux](https://github.com/llesieur99/labo-des-petits/issues/13) | 04,06 |
| 07 | P1 | [#14 · Musique, geste, création · 7 jeux](https://github.com/llesieur99/labo-des-petits/issues/14) | 04,06 |
| 07 | P1 | [#15 · Autonomie · 7 jeux](https://github.com/llesieur99/labo-des-petits/issues/15) | 04,06 |
| 08 | P2 | [#16 · Harmoniser les animations et les retours](https://github.com/llesieur99/labo-des-petits/issues/16) | 04,05,06 |
| 09 | P2 | [#17 · Reprendre le dernier jeu depuis l’accueil](https://github.com/llesieur99/labo-des-petits/issues/17) | 01,05 |
| 10 | P1 | [#18 · Valider la version sur iPhone et iPad](https://github.com/llesieur99/labo-des-petits/issues/18) | 01,02,03,04,05,06,07,08,09 |
| 10 | P2 | [#19 · Actualiser les supports publics](https://github.com/llesieur99/labo-des-petits/issues/19) | 07,08,09 |

## Mesures de départ et critères de sortie

Les mesures initiales viennent de l’audit de la version 1.3.0 au commit
`fea0e44`. Les essais complémentaires étaient locaux. Les intégrer aux tests
durables avant de conclure que les régressions sont couvertes.

| Contrôle | Résultat initial | Résultat attendu |
|---|---|---|
| Suite standard | 2 503 tests réussis, 5 contrôles sur 5 | Tous les tests réussissent, y compris les nouveaux |
| Parties complètes | 960 cas aux niveaux 1, 2, 3, 5 et 8 sur 390 × 844, plus 576 aux niveaux 4, 6 et 7 sur 320 × 568 | 48 jeux × 4 âges × 8 niveaux, soit 1 536 parties avec récompense, rejeu et retour |
| Portrait compact à 200 % | 384 réussites sur 384 | Préserver les 384 réussites |
| Paysage compact à 200 % | 332 réussites sur 384 | 384 réussites, sans débordement et avec commandes accessibles |
| Limite et profils | Rejeu après 15 minutes et limite héritée après suppression | Aucun rejeu hors limite ni réglage hérité |
| Appareils réels | Non vérifiés pendant l’audit | Recette iPhone et iPad documentée dans le ticket 18 |

Pour reproduire les essais, étendre [les parties complètes](../test/jeu/parties_completes_test.dart)
avec la graine 1526 pour les niveaux supplémentaires. Étendre [les tests d’écran](../test/jeu/catalogue_ecrans_test.dart)
avec les tailles 320 × 568 et 568 × 320, la police Andika, les marges système,
le texte à 200 %, les niveaux 1 et 8 et les quatre âges. Les 52 échecs en
paysage comprennent 30 débordements et 22 centres de cible hors écran après
défilement automatique. Vérifier le geste sur appareil avant de conclure
qu’une partie est bloquée.

## Validation et diffusion

[Suivi des observations familiales et des essais sur appareils physiques](publication/1.4.0/VALIDATIONS.md)

1. Avant chaque lot, vérifier le comportement existant et préserver les profils et collants déjà acquis. Ne créer aucune activité.
2. Avant de fusionner, suivre [les contrôles du projet](../AGENTS.md) et [le processus GitHub](../WORKFLOW-GITHUB.md). Référencer les tickets traités dans la modification.
3. Vérifier avec des familles que les gestes sont compréhensibles sans lecture. Documenter séparément les tests automatisés, les essais sur appareils et les retours anonymisés. Éviter les classements, notes et séries quotidiennes imposées.
4. Consigner la version, le build, les résultats et les risques résiduels dans le ticket 18. La préparation ne déclenche ni envoi TestFlight ni soumission App Store. Suivre distinctement les décisions de diffusion, l’état Apple et la disponibilité publique.
