import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';

import '../../core/utils/app_routes.dart';
import '../../core/utils/constants.dart';
import '../../domain/entities/product_entity.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/product_card.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<ProductEntity> _products;
  late final List<ProductEntity> _offers;
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0, viewportFraction: 0.85);

    _products = Constants.mockProducts.map((product) => ProductEntity(
      id: product['id'] as String,
      title: product['title'] as String,
      description: product['description'] as String,
      price: product['price'] as double,
      imageUrl: product['imageUrl'] as String,
      isLocal: product['isLocal'] as bool,
    )).toList();

    _offers = Constants.mockOffers.map((offer) => ProductEntity(
      id: offer['id'] as String,
      title: offer['title'] as String,
      description: offer['description'] as String,
      price: 0.0, // Offers don't have prices in the mock data
      imageUrl: offer['imageUrl'] as String,
      isLocal: offer['isLocal'] as bool,
    )).toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    Provider.of<LanguageProvider>(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.appTitle,
        additionalActions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.cart);
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.signOut();
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Refresh products if needed
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome message
              if (authProvider.currentUser != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Text(
                    '${localizations.welcome}, ${authProvider.currentUser!.fullName}!',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),

              // 🔥 Hot Offers as PageView Slider
              Text(
                localizations.hotOffers,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 220,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _offers.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final offer = _offers[index];
                    return AnimatedPadding(
                      duration: const Duration(milliseconds: 300),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: _currentPage == index ? 0 : 20,
                      ),
                      child: Card(
                        elevation: _currentPage == index ? 6 : 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.blue.shade50,
                                Colors.blue.shade100,
                              ],
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              offer.isLocal
                                  ? SvgPicture.asset(
                                '${Constants.imagePath}${offer.imageUrl}',
                                height: 100,
                                width: 100,
                              )
                                  : Image.network(
                                offer.imageUrl,
                                height: 100,
                                width: 100,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                offer.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _offers.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? Colors.blueAccent
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 🛍 Our Products as Vertical List
              Text(
                localizations.ourProducts,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: ProductCard(
                      product: _products[index],
                      onAddToCart: () async {
                        await cartProvider.addItemToCart(_products[index]);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(localizations.addedToCart),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      isHorizontal: false, // keep vertical layout
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
