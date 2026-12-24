import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/cart_item.dart';
import '../theme/kova_colors.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> items;
  final VoidCallback onCartChanged;

  const CartScreen({
    super.key,
    required this.items,
    required this.onCartChanged,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _promoController = TextEditingController(text: 'KOVA20');
  bool _promoApplied = true;
  final double _discountAmount = 8.00;

  double get _subtotal {
    double sum = 0;
    for (var item in widget.items) {
      sum += item.price * item.quantity;
    }
    return sum;
  }

  double get _total {
    final discount =
    (_promoApplied && widget.items.isNotEmpty) ? _discountAmount : 0.0;
    final total = _subtotal - discount;
    if (total < 0) return 0;
    return total;
  }

  void _applyPromo() {
    setState(() {
      _promoApplied = _promoController.text.trim().toUpperCase() == 'KOVA20';
    });
    _showSnack(
      _promoApplied ? 'Promo code KOVA20 applied!' : 'Invalid promo code',
      _promoApplied ? KovaColors.success : KovaColors.error,
    );
  }

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.inter()),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF161412) : KovaColors.background;
    final cardColor = isDark ? const Color(0xFF231F1C) : KovaColors.surfaceContainerLowest;
    final textColor = isDark ? KovaColors.surface : KovaColors.charcoal;
    final subTextColor = isDark ? KovaColors.mutedClay : KovaColors.outline;
    final borderColor = isDark ? Colors.white12 : KovaColors.outlineVariant;
    final summaryBg = isDark ? const Color(0xFF231F1C) : KovaColors.surfaceContainer;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: cardColor,
            child: IconButton(
              icon: Icon(Icons.arrow_back, size: 18, color: textColor),
              onPressed: () {},
            ),
          ),
        ),
        title: Text(
          'My Cart (${widget.items.length} Items)',
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
      body: widget.items.isEmpty
          ? Center(
        child: Text(
          'Your cart is empty',
          style: GoogleFonts.playfairDisplay(fontSize: 20, color: subTextColor),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.items.length,
              itemBuilder: (context, index) => _buildCartItem(
                index,
                widget.items[index],
                isDark,
                cardColor,
                textColor,
                subTextColor,
                borderColor,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _promoController,
                    style: GoogleFonts.inter(color: textColor, fontSize: 14),
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.local_offer_outlined, size: 18, color: subTextColor),
                      hintText: 'Promo code',
                      hintStyle: GoogleFonts.inter(color: subTextColor, fontSize: 14),
                      filled: true,
                      fillColor: cardColor,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: borderColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: KovaColors.primary),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _applyPromo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? KovaColors.primary : KovaColors.charcoal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Text('Apply', style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: summaryBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  _summaryRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}', textColor, subTextColor),
                  const SizedBox(height: 8),
                  _summaryRow('Shipping', 'Free', textColor, subTextColor),
                  if (_promoApplied) ...[
                    const SizedBox(height: 8),
                    _summaryRow('Discount (KOVA20)', '-\$${_discountAmount.toStringAsFixed(2)}', KovaColors.primary, subTextColor),
                  ],
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Divider(color: borderColor, height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.w600, color: textColor)),
                      Text('\$${_total.toStringAsFixed(2)}', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600, color: textColor)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _showSnack('Proceeding to checkout (\$${_total.toStringAsFixed(2)})', KovaColors.primary),
                style: ElevatedButton.styleFrom(
                  backgroundColor: KovaColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Proceed to Checkout', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(int index, CartItem item, bool isDark, Color cardColor, Color textColor, Color subTextColor, Color borderColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(item.image, width: 72, height: 72, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.w600, color: textColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() => widget.items.removeAt(index));
                        widget.onCartChanged();
                      },
                      child: Icon(Icons.delete_outline, size: 18, color: subTextColor),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(item.subtitle, style: GoogleFonts.inter(fontSize: 12, color: subTextColor)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${item.price.toStringAsFixed(2)}', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: textColor)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : KovaColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          _qtyButton(Icons.remove, textColor, () {
                            if (item.quantity > 1) {
                              setState(() => item.quantity--);
                              widget.onCartChanged();
                            }
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text('${item.quantity}', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textColor)),
                          ),
                          _qtyButton(Icons.add, textColor, () {
                            setState(() => item.quantity++);
                            widget.onCartChanged();
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color valueColor, Color labelColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 14, color: labelColor)),
        Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: valueColor)),
      ],
    );
  }
}