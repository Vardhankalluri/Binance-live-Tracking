import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PriceCard extends StatelessWidget {
  final String price;
  final String quantity;
  final String previousPrice;

  const PriceCard({
    required this.price,
    required this.quantity,
    required this.previousPrice,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isUp = double.tryParse(price)! >= double.tryParse(previousPrice)!;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isUp ? Colors.greenAccent[400] : Colors.redAccent[400],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Price: \$ $price",
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black, // Set text color to black
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Quantity: $quantity",
            style: GoogleFonts.poppins(
              fontSize: 18,
              color: Colors.black, // Optional: set quantity color to black too
            ),
          ),
        ],
      ),
    );
  }
}
