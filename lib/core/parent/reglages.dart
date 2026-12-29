import 'package:shared_preferences/shared_preferences.dart';

import '../audio/manifeste_audio.dart';
import '../contenu/modele/activite.dart';

/// Les réglages de l'app, en `shared_preferences` : tout ce qui n'est pas
/// la progression elle-même (qui vit en SQLite).
class Reglages {
  static const _cleDeck = 'deck';
  static const _cleVoix = 'voix';
  static const _cleMicro = 'microAutorise';
  static const _cleProfilActif = 'profilActif';
  static const _cleRespecterSilencieux = 'respecterSilencieux';

  final SharedPreferences _prefs;

  Reglages(this._prefs, {this.horloge = DateTime.now});
  final DateTime Function() horloge;

  static Future<Reglages> charger() async =>
      Reglages(await SharedPreferences.getInstance());

  bool guideVu(int profilId, String geste) =>
      _prefs.getBool('guide.v1.$profilId.$geste') ?? false;

  Future<void> marquerGuideVu(int profilId, String geste) =>
      _prefs.setBool('guide.v1.$profilId.$geste', true);

  // ── Deck (Québec / France) ──
  Deck get deck {
    final id = _prefs.getString(_cleDeck) ?? Deck.qc.id;
    return Deck.values.firstWhere((d) => d.id == id, orElse: () => Deck.qc);
  }

  Future<void> setDeck(Deck deck) => _prefs.setString(_cleDeck, deck.id);

  // ── Voix (Antoine par défaut, Sylvie au choix — décision LP 2026-10-16) ──
  String get voix => _prefs.getString(_cleVoix) ?? VoixDisponibles.defaut;

  Future<void> setVoix(String voix) => _prefs.setString(_cleVoix, voix);

  // ── Micro (toujours accordé par le parent depuis son espace) ──
  /// Vrai si le parent a autorisé les jeux à enregistrer la voix.
  /// La permission iOS est demandée en plus, au moment de l'activation.
  bool get microAutorise => _prefs.getBool(_cleMicro) ?? false;

  Future<void> setMicroAutorise(bool valeur) =>
      _prefs.setBool(_cleMicro, valeur);

  // ── Dernier profil utilisé ──
  int? get profilActifId => _prefs.getInt(_cleProfilActif);

  Future<void> setProfilActif(int profilId) =>
      _prefs.setInt(_cleProfilActif, profilId);

  // ── Mode silencieux ──
  /// Faux par défaut : l'app parle même si le téléphone est en silencieux.
  bool get respecterSilencieux =>
      _prefs.getBool(_cleRespecterSilencieux) ?? false;

  Future<void> setRespecterSilencieux(bool valeur) =>
      _prefs.setBool(_cleRespecterSilencieux, valeur);

  // ── Limite de temps quotidienne, par enfant (0 = illimité) ──
  int limiteMinutes(int profilId) => _prefs.getInt('limite.$profilId') ?? 0;

  Future<void> setLimiteMinutes(int profilId, int minutes) =>
      _prefs.setInt('limite.$profilId', minutes);

  String get _jour {
    final date = horloge();
    return '${date.year}-${date.month}-${date.day}';
  }

  Duration tempsJoue(int id) {
    final valeur = _prefs.getStringList('temps.$id');
    if (valeur != null) {
      return valeur.first == _jour
          ? Duration(milliseconds: int.parse(valeur.last))
          : Duration.zero;
    }
    // Compatibilité avec les compteurs de la version 1.3.
    return Duration(
      minutes: _prefs.getString('jour.$id') == _jour
          ? _prefs.getInt('minutes.$id') ?? 0
          : 0,
    );
  }

  int minutesAujourdhui(int id) => tempsJoue(id).inMinutes;

  Future<void> ajouterTemps(int id, Duration duree) async {
    if (duree <= Duration.zero) return;
    final total = tempsJoue(id) + duree;
    await _prefs.setStringList('temps.$id', [_jour, '${total.inMilliseconds}']);
  }

  Future<void> ajouterMinutes(int id, int minutes) =>
      ajouterTemps(id, Duration(minutes: minutes));

  int bonus(int id) => _prefs.getString('jourBonus.$id') == _jour
      ? _prefs.getInt('bonus.$id') ?? 0
      : 0;

  Future<void> prolonger(int id) async {
    final minutes = bonus(id) + 5;
    await _prefs.setInt('bonus.$id', minutes);
    await _prefs.setString('jourBonus.$id', _jour);
  }

  Future<void> remettreTempsAZero(int id) async {
    for (final cle in ['temps', 'minutes', 'jour', 'bonus', 'jourBonus']) {
      await _prefs.remove('$cle.$id');
    }
  }

  String? dernierJeu(int id) => _prefs.getString('dernierJeu.$id');
  Future<void> memoriserJeu(int id, String jeu) =>
      _prefs.setString('dernierJeu.$id', jeu);
  Future<void> oublierJeu(int id) => _prefs.remove('dernierJeu.$id');

  Future<void> oublierProfil(int id) async {
    await oublierJeu(id);
    await remettreTempsAZero(id);
    await _prefs.remove('limite.$id');
    if (profilActifId == id) await _prefs.remove(_cleProfilActif);
    for (final cle in _prefs.getKeys().where(
      (k) => k.startsWith('guide.v1.$id.'),
    )) {
      await _prefs.remove(cle);
    }
  }

  Duration? tempsRestant(int id) {
    final limite = limiteMinutes(id);
    if (limite <= 0) return null;
    final restant = Duration(minutes: limite + bonus(id)) - tempsJoue(id);
    return restant.isNegative ? Duration.zero : restant;
  }

  bool peutJouer(int id) => tempsRestant(id) != Duration.zero;
}
