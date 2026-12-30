import '../product_details/details_screen.dart';
import '../product_details/product_model.dart';
import '../../core/auth/auth_session.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'home_service.dart';
import 'widgets/product_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];
  bool isLoading = true;
  bool hasError = false;
  String selectedCategory = 'All';
  String searchText = '';

  final List<String> categories = ['All', 'Jewelry', 'Hair Accessories', 'Bags', 'Beauty'];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });
    try {
      products = await HomeService().getProducts();
    } catch (e) {
      hasError = true;
    }
    if (!mounted) return;
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    List<Product> shown = products.where((p) {
      bool sameCategory = selectedCategory == 'All' || p.category == selectedCategory;
      bool sameName = p.name.toLowerCase().contains(searchText.toLowerCase());
      return sameCategory && sameName;
    }).toList();

    return Scaffold(
      backgroundColor: KovaColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ValueListenableBuilder<String>(
  valueListenable: AuthSession.instance.userName,
  builder: (_, name, __) => Text(
    'Hello, $name!',
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      fontFamily: 'serif',
      color: KovaColors.charcoal,
    ),
  ),
),
                    Text('San Francisco, CA', style: TextStyle(fontSize: 12, color: KovaColors.outline)),
                  ],
                ),
                Icon(Icons.notifications_none, color: KovaColors.charcoal),
              ],
            ),
            const SizedBox(height: 12),

            TextField(
              onChanged: (value) => setState(() => searchText = value),
              style: const TextStyle(color: KovaColors.charcoal),
              decoration: InputDecoration(
                hintText: 'Search accessories, jewelry, beauty..',
                hintStyle: const TextStyle(fontSize: 13, color: KovaColors.outline),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 12),

            buildBanner(),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildTitle('Categories'),
                TextButton(
                  onPressed: () => setState(() => selectedCategory = 'All'),
                  child: const Text('See All', style: TextStyle(color: KovaColors.primary)),
                ),
              ],
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: categories.map((category) {
                  bool isSelected = category == selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: KovaColors.charcoal,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : KovaColors.charcoal),
                      onSelected: (value) => setState(() => selectedCategory = category),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // 5- Products
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildTitle('Featured Essentials'),
                Text('${shown.length} items', style: const TextStyle(fontSize: 12, color: KovaColors.outline)),
              ],
            ),
            const SizedBox(height: 8),
            buildProducts(shown),
          ],
        ),
      ),
    );
  }

  Widget buildTitle(String text) {
    return Text(text, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, fontFamily: 'serif', color: KovaColors.charcoal));
  }

  Widget buildBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 180,
        child: Stack(
          children: [
            appImage('assets/images/banner.jpg'),
            Container(
              width: 220,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Special Offer', style: TextStyle(fontSize: 12, color: Colors.white)),
                  const SizedBox(height: 4),
                  const Text('20% OFF Summer Accessories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: Colors.white)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => setState(() => selectedCategory = 'All'),
                    child: const Text('Shop Now'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProducts(List<Product> shown) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasError) {
      return Center(
        child: TextButton(onPressed: loadProducts, child: const Text('Something went wrong, try again')),
      );
    }
    if (shown.isEmpty) {
      return const Center(child: Text('No products found', style: TextStyle(color: KovaColors.outline)));
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: shown.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        mainAxisExtent: 310,
      ),
      itemBuilder: (context, index) {
        Product product = shown[index];
        return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(
                        products: [
                          ProductDetailsModel(
                            id: product.name.toLowerCase().replaceAll(' ', '_'),
                            title: product.name,
                            category: product.category,
                            description: sampleKovaProduct.description,
                            price: product.price,
                            rating: product.rating,
                            reviewsCount: sampleKovaProduct.reviewsCount,
                            images: [product.image, ...sampleKovaProduct.images],
                            colorHexes: sampleKovaProduct.colorHexes,
                            colorNames: sampleKovaProduct.colorNames,
                            ratingBreakdown: sampleKovaProduct.ratingBreakdown,
                            reviews: sampleKovaProduct.reviews,
                          ),
                          sampleKovaProduct,
                        ],
                        onAddToCart: (selectedProduct, colorIndex, qty) {
    final colors = selectedProduct.colorNames;
    final colorName = (colorIndex >= 0 && colorIndex < colors.length) ? colors[colorIndex] : null;
    AuthSession.instance.addProductToCart(
      selectedProduct,
      quantity: qty,
      selectedColor: colorName,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${selectedProduct.title} (x$qty) added to cart')),
    );
  },
                      ),
                    ),
                  );
                },
                child: ProductCard(
          product: product,
          onFavorite: () => setState(() => product.isFavorite = !product.isFavorite),
          onAddToCart: () { AuthSession.instance.addProductToCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.name} added to cart')),
            );
          },
        ),
              );
      },
    );
  }
}







