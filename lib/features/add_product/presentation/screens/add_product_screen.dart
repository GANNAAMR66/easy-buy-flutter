import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/validate_product.dart';
import '../logic/add_product_logic.dart';
import '../widgets/category_dropdown.dart';
import '../widgets/labeled_text_field.dart';

class AddProductScreen extends StatefulWidget {
  final GetCategories getCategories;
  final AddProduct addProduct;
  final ValidateProduct validateProduct;

  const AddProductScreen({
    super.key,
    required this.getCategories,
    required this.addProduct,
    required this.validateProduct,
  });

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen>
    with AddProductLogic {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        leading: Center(
          child: IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColors.white,
              side: BorderSide(color: AppColors.border),
            ),
            icon: Icon(Icons.arrow_back, color: AppColors.text),
            onPressed: () {
              Navigator.maybePop(context);
            },
          ),
        ),
        title: Text(
          'Add New Product',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: AppColors.text,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: pickProductImage,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: _buildPickedOrAssetImage(selectedImagePath),
                  ),
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Change Photo',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),
            LabeledTextField(
              label: 'Product Name',
              hintText: 'e.g., Amber Claw Clip',
              controller: nameController,
            ),

            SizedBox(height: 12),
            CategoryDropdown(
              isLoading: isLoadingCategories,
              categories: categories,
              selectedCategory: selectedCategory,
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
            ),

            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LabeledTextField(
                    label: 'Price (\$)',
                    hintText: '14.00',
                    controller: priceController,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: LabeledTextField(
                    label: 'Stock Quantity',
                    hintText: '45',
                    controller: stockController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),

            SizedBox(height: 12),
            LabeledTextField(
              label: 'Description',
              hintText: 'Handcrafted claw clip with warm tortoiseshell resin...',
              controller: descriptionController,
              maxLines: 3,
            ),

            SizedBox(height: 20),
            if (errorMessage != null) Text(errorMessage!),
            ElevatedButton(
              onPressed: isSubmitting ? null : submitProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.button,
                foregroundColor: AppColors.white,
                minimumSize: Size.fromHeight(48),
              ),
              child: Text(isSubmitting ? 'Publishing...' : 'Publish Product'),
            ),
          ],
        ),
      ),
    );
  }
  String? selectedImagePath;

  Future<void> pickProductImage() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null || !mounted) return;
    setState(() {
      selectedImagePath = file.path;
    });
  }

  Widget _buildPickedOrAssetImage(String? pickedPath) {
    if (pickedPath != null && pickedPath.trim().isNotEmpty) {
      final clean = pickedPath.trim();
      final filePath = clean.startsWith('file://') ? Uri.parse(clean).toFilePath() : clean;
      return Image.file(
        File(filePath),
        height: 154,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Image.asset(
          'assets/images/Amber Claw Clip.jpg',
          height: 154,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    }
    return Image.asset(
      'assets/images/Amber Claw Clip.jpg',
      height: 154,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
