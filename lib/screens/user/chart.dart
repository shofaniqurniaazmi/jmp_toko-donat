import 'package:flutter/material.dart';
import '../../models/chart_model.dart';
import '../user/checkout_screen.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  // simpan status checkbox tiap item
  final Map<int, bool> selectedItems = {};

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final isTablet = media.width > 600;
    final horizontalPadding = media.width * 0.05;
    final verticalPadding = media.height * 0.02;
    final fontSize = isTablet ? 20.0 : media.width * 0.045;
    final buttonHeight = isTablet ? 60.0 : media.height * 0.06;
    final imageSize = isTablet ? 80.0 : media.width * 0.15;

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFB6C1),
        title: Text(
          'Keranjang Belanja',
          style: TextStyle(
            fontSize: isTablet ? 24 : media.width * 0.05,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        child: cartItems.isEmpty
            ? _buildEmptyCart(media, fontSize, buttonHeight)
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  final isSelected = selectedItems[index] ?? false;

                  return Card(
                    color: Colors.white,
                    margin:
                    EdgeInsets.symmetric(vertical: media.height * 0.01),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: media.height * 0.01,
                        horizontal: media.width * 0.03,
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: isSelected,
                            activeColor: Colors.pinkAccent,
                            onChanged: (value) {
                              setState(() {
                                selectedItems[index] = value ?? false;
                              });
                            },
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              item.image,
                              width: imageSize,
                              height: imageSize,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: media.width * 0.04),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: TextStyle(
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.pinkAccent,
                                  ),
                                ),
                                SizedBox(height: media.height * 0.005),
                                Text(
                                  '\$${item.price.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: fontSize * 0.9,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: Colors.pinkAccent,
                              size:
                              isTablet ? 28 : media.width * 0.07,
                            ),
                            onPressed: () {
                              setState(() {
                                cartItems.removeAt(index);
                                selectedItems.remove(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bagian total harga & checkout
            if (cartItems.isNotEmpty)
              _buildTotalSection(
                  media, fontSize, buttonHeight, selectedItems),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCart(Size media, double fontSize, double buttonHeight) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            color: Colors.pinkAccent,
            size: media.width * 0.25,
          ),
          SizedBox(height: media.height * 0.03),
          Text(
            'Belum ada item di keranjang 🛒',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: media.height * 0.02),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              minimumSize: Size(media.width * 0.6, buttonHeight),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              'Kembali ke Beranda',
              style: TextStyle(
                fontSize: fontSize * 0.9,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(Size media, double fontSize, double buttonHeight,
      Map<int, bool> selectedItems) {
    final selectedCart = <dynamic>[];
    double total = 0.0;

    for (int i = 0; i < cartItems.length; i++) {
      if (selectedItems[i] == true) {
        selectedCart.add(cartItems[i]);
        total += cartItems[i].price;
      }
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: media.width * 0.05,
        vertical: media.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade100.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total:',
            style: TextStyle(
              fontSize: fontSize * 1.1,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          Text(
            '\$${total.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: fontSize * 1.2,
              fontWeight: FontWeight.bold,
              color: Colors.pinkAccent,
            ),
          ),
          ElevatedButton(
            onPressed: selectedCart.isEmpty
                ? null
                : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutScreen(
                    total: total,
                    itemCount: selectedCart.length,
                  ),
                ),
              );
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              minimumSize: Size(media.width * 0.3, buttonHeight),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Checkout',
              style: TextStyle(
                fontSize: fontSize * 0.9,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
