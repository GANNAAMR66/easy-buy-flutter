import 'dart:io';
import 'package:flutter/material.dart';
import 'product_model.dart';
import 'review_section.dart';

class ProductDetailsScreen extends StatefulWidget {
  final List<ProductDetailsModel> products;
  final void Function(ProductDetailsModel product, int colorIndex, int qty)?
  onAddToCart;

  const ProductDetailsScreen({
    super.key,
    required this.products,
    this.onAddToCart,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int productIndex = 0;
  int colorIndex = 0;
  int quantity = 1;
  bool isFavorite = true;
  ProductDetailsModel get product => widget.products[productIndex];

  @override
  Widget build(BuildContext context) {
    final mainColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: mainColor,
            onPressed: () => setState(() => isFavorite = !isFavorite),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          buildImages(mainColor),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildInfo(mainColor),
                const SizedBox(height: 12),
                Card(
                  child: ExpansionTile(
                    key: ValueKey(product.id),
                    initiallyExpanded: true,
                    shape: const Border(),
                    title: const Text('Description'),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [Text(product.description)],
                  ),
                ),
                const SizedBox(height: 16),
                Text('Color: ${product.colorNames[colorIndex]}'),
                Row(children: [buildColors(), const Spacer(), buildQuantity()]),
                const SizedBox(height: 16),
                ReviewSection(product: product),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: buildAddButton(),
    );
  }
  Widget buildInfo(Color mainColor) {
    const bigText = TextStyle(fontSize: 22, fontWeight: FontWeight.bold);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Chip(
              label: Text(product.category, style: TextStyle(color: mainColor)),
            ),
            Text('${product.rating} ★ (${product.reviewsCount} Reviews)'),
          ],
        ),
        Row(
          children: [
            Expanded(child: Text(product.title, style: bigText)),
            Text('\$${product.price.toStringAsFixed(2)}', style: bigText),
          ],
        ),
      ],
    );
  }
  Widget buildImages(Color mainColor) {
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: PageView.builder(
            key: const PageStorageKey('images'),
            itemCount: widget.products.length,
            onPageChanged: (i) => setState(() {
              productIndex = i;
              colorIndex = 0;
              quantity = 1;
            }),
            itemBuilder: (context, i) => _buildSmartImage(widget.products[i].images.first,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.products.length,
                (i) => Icon(
              Icons.circle,
              size: 8,
              color: i == productIndex ? mainColor : Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
  Widget buildColors() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        product.colorHexes.length,
            (i) => IconButton(
          onPressed: () => setState(() => colorIndex = i),
          icon: Icon(
            i == colorIndex ? Icons.check_circle : Icons.circle,
            color: Color(product.colorHexes[i]),
            size: 32,
          ),
        ),
      ),
    );
  }
  Widget buildQuantity() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: quantity > 1 ? () => setState(() => quantity--) : null,
          icon: const Icon(Icons.remove),
        ),
        Text('$quantity'),
        IconButton(
          onPressed: () => setState(() => quantity++),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
  Widget buildAddButton() {
    final total = product.price * quantity;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Total Price'),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Add to Cart'),
                onPressed: () {
                  widget.onAddToCart
                      ?.call(product, colorIndex, quantity);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


Widget _buildSmartImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
}) {
  final clean = path.trim();
  if (clean.startsWith('assets/')) {
    return Image.asset(clean, width: width, height: height, fit: fit, errorBuilder: errorBuilder);
  }
  final filePath = clean.startsWith('file://') ? Uri.parse(clean).toFilePath() : clean;
  return Image.file(File(filePath), width: width, height: height, fit: fit, errorBuilder: errorBuilder);
}
