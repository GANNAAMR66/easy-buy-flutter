import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../home_service.dart';

Widget appImage(String path) {
  Widget errorIcon(BuildContext context, Object error, StackTrace? stack) {
    return Container(
      color: KovaColors.surfaceContainer,
      child: const Icon(Icons.image_outlined, color: KovaColors.outline),
    );
  }

  if (path.startsWith('http')) {
    return Image.network(path, fit: BoxFit.cover, width: double.infinity, height: double.infinity, errorBuilder: errorIcon);
  }
  return _buildSmartImage(path, fit: BoxFit.cover, width: double.infinity, height: double.infinity, errorBuilder: errorIcon);
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onFavorite;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: KovaColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: Stack(
              children: [
                appImage(product.image),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      iconSize: 18,
                      color: KovaColors.primary,
                      icon: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border),
                      onPressed: onFavorite,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category, style: const TextStyle(fontSize: 11, color: KovaColors.outline)),
                const SizedBox(height: 4),
                SizedBox(
                  height: 40,
                  child: Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'serif', color: KovaColors.charcoal),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${product.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: KovaColors.charcoal)),
                    Text('${product.rating} ★', style: const TextStyle(fontSize: 12, color: KovaColors.outline)),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onAddToCart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: KovaColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildSmartImage(String path, {double? width, double? height, BoxFit fit = BoxFit.cover, Widget Function(BuildContext, Object, StackTrace?)? errorBuilder}) {
  final clean = path.trim();
  final isAsset = clean.startsWith('assets/');
  if (isAsset) {
    return Image.asset(clean, width: width, height: height, fit: fit, errorBuilder: errorBuilder);
  }
  final filePath = clean.startsWith('file://') ? Uri.parse(clean).toFilePath() : clean;
  return Image.file(File(filePath), width: width, height: height, fit: fit, errorBuilder: errorBuilder);
}
