import 'package:flutter/material.dart';
import '../models/bicycle.dart';

class DetailsPage extends StatelessWidget {
  final Bicycle bicycle;

  const DetailsPage({Key? key, required this.bicycle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.network(
              bicycle.imageUrl,
              fit: BoxFit.cover,
            ),
          ),

          // Foreground content
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bicycle.name,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Category: ${bicycle.category}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "\₱${bicycle.price.toStringAsFixed(2)} / hour",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 70), // space for floating button
                ],
              ),
            ),
          ),
        ],
      ),

      // Floating "Book Now" button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.black87,
        label: const Text("Book Now"),
        icon: const Icon(Icons.check),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Booking Confirmed"),
              content: Text("You have booked the ${bicycle.name}."),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
