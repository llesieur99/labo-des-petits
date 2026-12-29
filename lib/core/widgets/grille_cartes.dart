import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Des cartes à hauteur naturelle : une colonne sur téléphone, plusieurs
/// sur tablette, sans imposer un carré au texte ou aux commandes.
class GrilleCartes extends StatelessWidget {
  final List<Widget> enfants;
  final String libelle;
  final double largeurMin;
  final EdgeInsets padding;
  final Widget? entete;
  final Widget? pied;

  const GrilleCartes({
    super.key,
    required this.enfants,
    required this.libelle,
    this.entete,
    this.pied,
    this.largeurMin = 280,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, contraintes) {
      final largeur = math.max(0.0, contraintes.maxWidth - padding.horizontal);
      const espace = 16.0;
      final facteurTexte = MediaQuery.textScalerOf(context).scale(20) / 20;
      final minimum = largeurMin * math.max(1.0, facteurTexte);
      final colonnes = ((largeur + espace) / (minimum + espace)).floor().clamp(
        1,
        4,
      );
      final cote = (largeur - espace * (colonnes - 1)) / colonnes;
      return Scrollbar(
        thumbVisibility: true,
        child: Scrollable(
          controller: PrimaryScrollController.of(context),
          excludeFromSemantics: true,
          viewportBuilder: (context, offset) => _ZoneCartes(
            libelle: libelle,
            position: offset as ScrollPosition,
            child: Viewport(
              offset: offset,
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      spacing: espace,
                      children: [
                        ?entete,
                        Wrap(
                          spacing: espace,
                          runSpacing: espace,
                          children: [
                            for (final enfant in enfants)
                              SizedBox(width: cote, child: enfant),
                          ],
                        ),
                        ?pied,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Le nom et les actions doivent appartenir au même nœud pour VoiceOver.
/// Chaque carte conserve son propre libellé et son action.
class _ZoneCartes extends SingleChildRenderObjectWidget {
  final String libelle;
  final ScrollPosition position;
  const _ZoneCartes({
    required this.libelle,
    required this.position,
    required super.child,
  });

  @override
  _DefilementCartes createRenderObject(BuildContext context) =>
      _DefilementCartes(libelle, position);

  @override
  void updateRenderObject(
    BuildContext context,
    _DefilementCartes renderObject,
  ) {
    renderObject.actualiser(libelle, position);
  }
}

class _DefilementCartes extends RenderProxyBox {
  String _libelle;
  ScrollPosition _position;
  _DefilementCartes(this._libelle, this._position);

  void actualiser(String libelle, ScrollPosition position) {
    if (_libelle == libelle && _position == position) return;
    if (attached) _position.removeListener(markNeedsSemanticsUpdate);
    _libelle = libelle;
    _position = position;
    if (attached) _position.addListener(markNeedsSemanticsUpdate);
    markNeedsSemanticsUpdate();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _position.addListener(markNeedsSemanticsUpdate);
  }

  @override
  void detach() {
    _position.removeListener(markNeedsSemanticsUpdate);
    super.detach();
  }

  @override
  void performLayout() {
    super.performLayout();
    markNeedsSemanticsUpdate();
  }

  @override
  void describeSemanticsConfiguration(SemanticsConfiguration config) {
    super.describeSemanticsConfiguration(config);
    config
      ..isSemanticBoundary = true
      ..explicitChildNodes = true
      ..textDirection = TextDirection.ltr
      ..label = _libelle;
    final p = _position;
    if (!p.hasContentDimensions || p.maxScrollExtent <= p.minScrollExtent) {
      return;
    }
    config
      ..hasImplicitScrolling = true
      ..scrollPosition = p.pixels
      ..scrollExtentMin = p.minScrollExtent
      ..scrollExtentMax = p.maxScrollExtent
      ..onScrollToOffset = (cible) =>
          p.jumpTo(cible.dy.clamp(p.minScrollExtent, p.maxScrollExtent));
    if (p.extentAfter > 0) {
      config.onScrollUp = () =>
          p.moveTo(p.pixels + p.viewportDimension * 0.8, clamp: true);
    }
    if (p.extentBefore > 0) {
      config.onScrollDown = () =>
          p.moveTo(p.pixels - p.viewportDimension * 0.8, clamp: true);
    }
  }
}
