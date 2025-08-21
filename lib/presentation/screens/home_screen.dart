import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';

import '../../core/utils/app_routes.dart';
import '../../core/utils/constants.dart';
import '../../domain/entities/product_entity.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<ProductEntity> _products;
  late final List<ProductEntity> _offers;
  
  @override
  void initState() {
    super.initState();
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
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appTitle),
        actions: [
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
          // Refresh products
          // To be implemented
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
              
              // Hot Offers Section
              Text(
                localizations.hotOffers,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _offers.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: ProductCard(
                        product: _offers[index],
                        onAddToCart: () async {
                          await cartProvider.addItemToCart(_offers[index]);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(localizations.addedToCart),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                        isHorizontal: true,
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Our Products Section
              Text(
                localizations.ourProducts,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  return ProductCard(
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