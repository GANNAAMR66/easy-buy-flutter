class ReviewItem {
  final String name, date, comment, avatar;
  final double rating;

  const ReviewItem({
    required this.name,
    required this.date,
    required this.comment,
    required this.avatar,
    required this.rating,
  });
}

class ProductDetailsModel {
  final String id, title, category, description;
  final double price, rating;
  final int reviewsCount;
  final List<String> images;
  final List<String> colorNames;
  final List<int> colorHexes;
  final Map<int, double> ratingBreakdown;
  final List<ReviewItem> reviews;

  const ProductDetailsModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.images,
    required this.colorNames,
    required this.colorHexes,
    required this.ratingBreakdown,
    required this.reviews,
  });
}

const sampleKovaProduct = ProductDetailsModel(
  id: 'kova-1',
  title: 'Amber Claw Clip',
  category: 'Accessories',
  description:
  'Handcrafted claw clip with warm tortoiseshell resin and a gentle, high-tension gold spring. Designed to hold thick or fine hair comfortably all day without creasing.',
  price: 14.00,
  rating: 4.8,
  reviewsCount: 128,
  images: ['assets/images/Amber Claw Clip.jpg'],
  colorNames: ['Amber Tortoise', 'Warm Taupe', 'Obsidian'],
  colorHexes: [0xFFC85A32, 0xFFB89B8A, 0xFF1F1C1A],
  ratingBreakdown: {5: 0.85, 4: 0.11, 3: 0.04},
  reviews: [
    ReviewItem(
      name: 'Maya Lin',
      date: 'Dec 18, 2026',
      comment:
      'Perfect hold, gorgeous finish! The amber resin catches the light so nicely.',
      avatar: 'assets/images/avater.jpg',
      rating: 5.0,
    ),
  ],
);

const sampleProducts = [
  sampleKovaProduct,
  ProductDetailsModel(
    id: 'kova-2',
    title: 'Gold Hoop Earrings',
    category: 'Jewelry',
    description: 'Lightweight gold hoops for everyday wear.',
    price: 28,
    rating: 4.9,
    reviewsCount: 94,
    images: ['assets/images/Sculpted Gold Hoops.jpg'],
    colorNames: ['Gold', 'Silver', 'Rose Gold'],
    colorHexes: [0xFFD4AF37, 0xFFC0C0C0, 0xFFB76E79],
    ratingBreakdown: {5: 0.90, 4: 0.08, 3: 0.02},
    reviews: [
      ReviewItem(
        name: 'Sara Ali',
        date: 'Dec 15, 2026',
        comment: 'Light and comfortable, I wear them every day.',
        avatar: 'assets/images/avater.jpg',
        rating: 5.0,
      ),
    ],
  ),
  ProductDetailsModel(
    id: 'kova-3',
    title: 'Sienna Mini Clutch',
    category: 'Bags & Clutches',
    description: 'A compact clutch for everyday essentials.',
    price: 54,
    rating: 4.6,
    reviewsCount: 57,
    images: ['assets/images/Sienna Mini Clutch.jpg'],
    colorNames: ['Terracotta', 'Sand', 'Black'],
    colorHexes: [0xFFC85A32, 0xFFD2B48C, 0xFF1F1C1A],
    ratingBreakdown: {5: 0.75, 4: 0.18, 3: 0.07},
    reviews: [
      ReviewItem(
        name: 'Nour Hassan',
        date: 'Dec 10, 2026',
        comment: 'Beautiful color and a very nice finish.',
        avatar: 'assets/images/avater.jpg',
        rating: 5.0,
      ),
    ],
  ),
];