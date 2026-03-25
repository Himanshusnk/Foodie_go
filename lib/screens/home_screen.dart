import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/product.dart';
import '../repositories/catalog_repository.dart';
import '../screens/about_screen.dart';
import '../screens/menu_screen.dart';
import '../widgets/cart_badge.dart';
import '../widgets/max_content_width.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.usingSupabase});

  static const routeName = '/';

  final bool usingSupabase;

  Future<void> _open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final catalogRepository = context.read<CatalogRepository>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍽️ Foodie Go'),
        actions: const [CartBadgeButton()],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ─── Hero Banner ───
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3D6B2E), Color(0xFF6B8754), Color(0xFF91B478)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: MaxContentWidth(
                maxWidth: 1000,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Craving something\ndelicious?',
                      style: theme.textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 42,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Fresh flavors, fast delivery. Explore our curated menu\nand treat yourself today.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      children: [
                        FilledButton.icon(
                          onPressed: () =>
                              Navigator.pushNamed(context, MenuScreen.routeName),
                          icon: const Icon(Icons.restaurant_menu),
                          label: const Text('Browse Menu'),
                        ),
                        OutlinedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, AboutScreen.routeName),
                          child: const Text('About Creators'),
                        ),
                      ],
                    ),
                    if (!usingSupabase)
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '⚡ Running in local fallback mode',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // ─── Bestsellers Section ───
            MaxContentWidth(
              maxWidth: 1000,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 28,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text('Our Bestsellers', style: theme.textTheme.titleLarge),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            FutureBuilder<List<Product>>(
              future: catalogRepository.fetchProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      'Failed to load bestsellers: ${snapshot.error}',
                    ),
                  );
                }

                final bestsellers = snapshot.data!
                    .where((item) => item.isBestSeller)
                    .take(3)
                    .toList();

                return MaxContentWidth(
                  maxWidth: 1000,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cardWidth = constraints.maxWidth >= 700
                            ? (constraints.maxWidth - 32) / 3
                            : constraints.maxWidth >= 460
                                ? (constraints.maxWidth - 16) / 2
                                : constraints.maxWidth;

                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: bestsellers.map((item) {
                            return SizedBox(
                              width: cardWidth,
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 180,
                                      width: double.infinity,
                                      child: Image.asset(
                                        item.imagePath,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        16, 14, 16, 4,
                                      ),
                                      child: Text(
                                        item.name,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        16, 0, 16, 14,
                                      ),
                                      child: Text(
                                        'Rs. ${item.price.toStringAsFixed(0)}',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // ─── Social Footer ───
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF2C4027),
              ),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              child: MaxContentWidth(
                maxWidth: 1000,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Follow us',
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 20),
                    _socialIcon(
                      Icons.facebook,
                      'https://www.facebook.com/profile.php?id=100094304440786&mibextid=ZbWKwL',
                    ),
                    const SizedBox(width: 12),
                    _socialIcon(
                      Icons.alternate_email,
                      'https://twitter.com/Foodie_go_?t=BTma1ZPXZN1uxE0IYAFkZw&s=09',
                    ),
                    const SizedBox(width: 12),
                    _socialIcon(
                      Icons.camera_alt_outlined,
                      'https://instagram.com/foodie_go._._?igshid=MzNlNGNkZWQ4Mg==',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialIcon(IconData icon, String url) {
    return Material(
      color: Colors.white12,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => _open(url),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
