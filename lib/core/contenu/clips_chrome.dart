/// Clips du « chrome » de l'app : retours, encouragements, encadrements.
/// Communs à tous les jeux, définis ici avec leur texte source pour que
/// l'export audio les génère comme les autres.
class ClipChrome {
  final String id;

  /// Le texte à dire — c'est la source de vérité pour la génération audio.
  final String texte;

  final String categorie;

  /// Ajustements SSML optionnels.
  final String? rate;
  final String? pitch;

  const ClipChrome(
    this.id,
    this.texte, {
    this.categorie = 'retour',
    this.rate,
    this.pitch,
  });
}

/// Tous les clips que l'app peut dire en dehors du contenu des activités.
const clipsChrome = <ClipChrome>[
  ClipChrome(
    'collant.decouverte',
    'Termine une partie pour gagner le drapeau.',
  ),
  ClipChrome(
    'collant.deuxEtoiles',
    'Gagne au moins deux étoiles dans une partie.',
  ),
  ClipChrome(
    'collant.troisEtoiles',
    'Trouve toutes les réponses du premier coup pour gagner la coupe.',
  ),
  ClipChrome(
    'collant.perseverance',
    'Termine cinq parties pour gagner le cœur.',
  ),

  ClipChrome(
    'retour.milo.1',
    'Je peux jouer avec toi, s’il te plaît ? Ou bien, tu me prêtes ton ballon après ton tour ?',
  ),
  ClipChrome(
    'retour.milo.2',
    'Stop, je n’aime pas ça. Ou bien, fais attention à moi, s’il te plaît.',
  ),
  ClipChrome(
    'retour.milo.3',
    'C’était mon tour. Ou bien, je passe après toi, d’accord ?',
  ),
  ClipChrome(
    'retour.milo.4',
    'Papa, tu peux m’aider ? Ou bien, montre-moi comment fermer mon manteau, s’il te plaît.',
  ),
  ClipChrome(
    'retour.milo.5',
    'Non merci, pas de câlin. Ou bien, je préfère faire un signe de la main.',
  ),
  ClipChrome(
    'retour.milo.6',
    'Je peux passer après toi ? Ou bien, préviens-moi quand tu as fini, s’il te plaît.',
  ),
  ClipChrome(
    'retour.milo.7',
    'Tu me prêtes ton crayon bleu, s’il te plaît ? Ou bien, je peux utiliser le bleu maintenant ?',
  ),
  ClipChrome(
    'retour.milo.8',
    'Stop, ça suffit. Ou bien, je ne veux plus de chatouilles.',
  ),
  ClipChrome(
    'retour.milo.9',
    'Tu peux me montrer la première pièce ? Ou bien, aide-moi à commencer, s’il te plaît.',
  ),

  // ── Réussites (variées pour ne pas lasser) ──
  ClipChrome('retour.bravo.1', 'Bravo !', rate: '+5%'),
  ClipChrome('retour.bravo.2', 'Super !', rate: '+5%'),
  ClipChrome('retour.bravo.3', 'Oui, c\'est ça !', rate: '+5%'),
  ClipChrome('retour.bravo.4', 'Excellent !', rate: '+5%'),
  ClipChrome('retour.bravo.5', 'Wow, bien joué !', rate: '+5%'),

  // ── Encore une chance (jamais de « non », jamais de reproche) ──
  ClipChrome('retour.encore.1', 'Presque ! On écoute encore.', rate: '-5%'),
  ClipChrome('retour.encore.2', 'Hmm, essaie encore.', rate: '-5%'),
  ClipChrome(
    'retour.encore.3',
    'Pas tout à fait. Je te le redis.',
    rate: '-5%',
  ),

  // ── Fin de partie ──
  ClipChrome('retour.fin.1', 'On a bien joué ! À tantôt !', rate: '-5%'),
  ClipChrome('retour.fin.2', 'C\'était super. À la prochaine !', rate: '-5%'),

  // ── Tracés (moteur M3 : lettres, sentiers, découpage) ──
  ClipChrome(
    'trace.bravo',
    'Bravo ! Tu as suivi tout le chemin !',
    rate: '+5%',
  ),

  // ── Consignes génériques ──
  ClipChrome(
    'consigne.repete',
    'Je te le redis.',
    categorie: 'consigne',
    rate: '-5%',
  ),
  ClipChrome(
    'consigne.touche',
    'Touche la bonne image.',
    categorie: 'consigne',
  ),
  ClipChrome(
    'consigne.ecoute',
    'Écoute bien…',
    categorie: 'consigne',
    rate: '-5%',
  ),
];
