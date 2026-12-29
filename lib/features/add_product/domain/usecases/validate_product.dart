// Returns an error message, or null if everything is valid
class ValidateProduct {
  String? call({
    required String name,
    required String? category,
    required String priceText,
    required String stockText,
    required String description,
  }) {
    double? price = double.tryParse(priceText.trim());
    int? stock = int.tryParse(stockText.trim());

    if (name.trim().isEmpty) {
      return 'Product name is required';
    }
    if (category == null || category.isEmpty) {
      return 'Please select a category';
    }
    if (price == null || price <= 0) {
      return 'Price must be a number greater than 0';
    }
    if (stock == null || stock < 0) {
      return 'Stock must be a whole number, 0 or more';
    }
    if (description.trim().isEmpty) {
      return 'Description is required';
    }
    return null;
  }
}
