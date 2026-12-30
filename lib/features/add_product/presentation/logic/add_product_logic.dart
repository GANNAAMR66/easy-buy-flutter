import '../../../home/home_service.dart' as home_svc;
import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';
import '../screens/add_product_screen.dart';

mixin AddProductLogic on State<AddProductScreen> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCategory = 'Hair Accessories';
  List<String> categories = [
    'Hair Accessories',
  ];

  bool isLoadingCategories = false;
  bool isSubmitting = false;
  String? errorMessage;
  bool imageSelectedPlaceholder = false;

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  Future fetchCategories() async {
    setState(() {
      isLoadingCategories = true;
    });

    List<String> result = await widget.getCategories();
    if (!mounted) return;

    setState(() {
      categories = result;
      if (!categories.contains(selectedCategory)) {
        selectedCategory = categories.first;
      }
      isLoadingCategories = false;
    });
  }

  String? validateInputs() {
    return widget.validateProduct(
      name: nameController.text,
      category: selectedCategory,
      priceText: priceController.text,
      stockText: stockController.text,
      description: descriptionController.text,
    );
  }

  void toggleImagePlaceholder() {
    setState(() {
      imageSelectedPlaceholder = !imageSelectedPlaceholder;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          imageSelectedPlaceholder ? 'image selected' : 'image removed',
        ),
      ),
    );
  }

  Future<void> submitProduct() async {
    if (isSubmitting) return;

    String? validationError = validateInputs();
    if (validationError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(validationError)));
      return;
    }

    setState(() {
      isSubmitting = true;
      errorMessage = null;
    });

    try {
      final product = Product(
        title: nameController.text.trim(),
        category: selectedCategory!,
        price: double.parse(priceController.text.trim()),
        stock: int.parse(stockController.text.trim()),
        description: descriptionController.text.trim(),
      );

      bool success = await widget.addProduct(product);
      if (!mounted) return;

      if (success) {
      final title = nameController.text.trim();
      final price = double.tryParse(priceController.text.trim()) ?? 0.0;
      if (title.isNotEmpty) {
        home_svc.HomeService.addCustomProduct(home_svc.Product(
            name: title,
            category: selectedCategory ?? 'General',
            image: 'assets/images/Amber Claw Clip.jpg',
            price: price,
            rating: 5.0,
          ),
        );
      }
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('product published')));

        nameController.clear();
        priceController.clear();
        stockController.clear();
        descriptionController.clear();
        selectedCategory = null;

        Navigator.maybePop(context, true);
      } else {
        setState(() {
          errorMessage = 'publish failed';
          _saveProductLocallyFallback();
        });
        if (errorMessage != null) { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage!))); }
      }
    } catch (e) {
      if (!mounted) return;

      _saveProductLocallyFallback();
      return;
      
    } finally {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    stockController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _saveProductLocallyFallback() {
    final title = nameController.text.trim();
    if (title.isEmpty) return;
    final price = double.tryParse(priceController.text.trim()) ?? 0.0;
    home_svc.HomeService.addCustomProduct(
      home_svc.Product(
        name: title,
        category: selectedCategory ?? 'General',
        image: 'assets/images/Amber Claw Clip.jpg',
        price: price,
        rating: 5.0,
      ),
    );
    if (!mounted) return;
    nameController.clear();
    priceController.clear();
    stockController.clear();
    descriptionController.clear();
    setState(() {
      errorMessage = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product published locally')),
    );
  }
}


