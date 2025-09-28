import 'package:flutter/material.dart';
import '../models/bicycle.dart';

class BicycleCard extends StatelessWidget {
  final Bicycle bicycle;
  final VoidCallback? onBook; // optional callback for booking

  const BicycleCard({
    Key? key,
    required this.bicycle,
    this.onBook,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Bike image
          ClipRRect(
            borderRadius:
                const BorderRadius.horizontal(left: Radius.circular(12)),
            child: Image.network(
              bicycle.imageUrl,
              width: 120,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),

          // Bike details + Book button
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bicycle.name,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    bicycle.category,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "\₱${bicycle.price.toStringAsFixed(2)} / hour",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: onBook ??
                          () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Booking Confirmed"),
                                content: Text(
                                    "You have booked the ${bicycle.name}."),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          },
                      child: const Text("Book Now"),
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
