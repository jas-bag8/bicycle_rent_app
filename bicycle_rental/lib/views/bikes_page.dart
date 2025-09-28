import 'package:flutter/material.dart';
import '../models/bicycle.dart';
import '../services/bicycle_service.dart';
import '../widgets/bicycle_card.dart';
import 'details_page.dart';

class BikesPage extends StatelessWidget {
  final List<Bicycle> bicycles = BicycleService.getBicycles();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Bicycles"),
        backgroundColor: Colors.black87,
      ),
      body: ListView.builder(
        itemCount: bicycles.length,
        itemBuilder: (context, index) {
          final bike = bicycles[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsPage(bicycle: bike),
                ),
              );
            },
            child: BicycleCard(bicycle: bike),
          );
        },
      ),
    );
  }
}
