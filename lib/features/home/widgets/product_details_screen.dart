import 'package:flutter/material.dart';
import '../../../core/auth/auth_session.dart';

class ProductDetailsScreen extends StatefulWidget {
  final dynamic product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _qty = 1;
  int _colorIdx = 0;
  bool _descExpanded = true;

  final List<String> _colors = const ['Amber Tortoise', 'Warm Sand', 'Espresso'];
  final List<Color> _swatches = const [
    Color(0xFF8B2E24),
    Color(0xFFB89B8C),
    Color(0xFF1F1D1C),
  ];

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final name = (p.name ?? 'Product').toString();
    final category = (p.category ?? 'Accessories').toString();
    final price = ((p.price ?? 0) as num).toDouble();
    final rating = (p.rating ?? 4.8).toString();
    final image = (p.image ?? 'assets/images/Amber Claw Clip.jpg').toString();
    final total = price * _qty;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
          IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    image,
                    height: 260,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 260,
                      color: Colors.black12,
                      child: const Icon(Icons.image_not_supported, size: 48),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(label: Text(category)),
                    Text('$rating ★ (128 Reviews)'),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ExpansionTile(
                  initiallyExpanded: _descExpanded,
                  onExpansionChanged: (v) => setState(() => _descExpanded = v),
                  title: const Text('Description'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        (p.description ?? 'Handcrafted daily essential designed for comfort and durability.')
                            .toString(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Color: ${_colors[_colorIdx]}'),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _qty > 1 ? () => setState(() => _qty--) : null,
                          icon: const Icon(Icons.remove),
                        ),
                        Text('$_qty', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        IconButton(
                          onPressed: () => setState(() => _qty++),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: List.generate(_swatches.length, (i) {
                    final selected = i == _colorIdx;
                    return GestureDetector(
                      onTap: () => setState(() => _colorIdx = i),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: _swatches[i],
                          shape: BoxShape.circle,
                          border: selected ? Border.all(color: Colors.black, width: 2.5) : null,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Price', style: TextStyle(fontSize: 12)),
                      Text(
                        '\$${total.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.shopping_bag_outlined),
                      label: const Text('Add to Cart'),
                      onPressed: () {
                        AuthSession.instance.addProductToCart(
                          p,
                          quantity: _qty,
                          selectedColor: _colors[_colorIdx],
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$name ($_qty) added to cart')),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
