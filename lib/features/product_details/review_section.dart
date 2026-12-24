import 'package:flutter/material.dart';
import 'product_model.dart';

class ReviewSection extends StatelessWidget {
  final ProductDetailsModel product;
  const ReviewSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Customer Reviews (${product.reviewsCount})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('See All')),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Column(
              children: [
                Text('${product.rating}', style: const TextStyle(fontSize: 32)),
                const Text('★★★★★'),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                children: [
                  for (final star in [5, 4, 3])
                    Row(
                      children: [
                        Text('$star'),
                        const SizedBox(width: 8),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: product.ratingBreakdown[star] ?? 0,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final review in product.reviews)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(review.avatar),
              ),
              title: Text(review.name),
              subtitle: Text('${review.date}\n${review.comment}'),
              trailing: Text('${review.rating} ★'),
              isThreeLine: true,
            ),
          ),
      ],
    );
  }
}
