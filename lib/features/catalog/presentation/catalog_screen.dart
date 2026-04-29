import 'package:flutter/material.dart';
import 'package:store_mobile/core/theme/design_tokens.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: Text('IcePlanet'),
          flexibleSpace: FlexibleSpaceBar(
            background: DecoratedBox(
              decoration: BoxDecoration(gradient: AppTokens.frostOverlay),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.all(AppTokens.space24),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Catalog — Phase 2 will wire products, search, categories, and the product detail with hero transitions.',
            ),
          ),
        ),
      ],
    );
  }
}
