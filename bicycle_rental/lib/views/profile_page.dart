import 'package:flutter/material.dart';
import '../widgets/profile_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.black87,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Main Profile Card
            const ProfileCard(
              name: "John Doe",
              email: "johndoe@example.com",
              avatarUrl:
                  "https://t3.ftcdn.net/jpg/03/70/29/26/360_F_370292674_QS5nA0bJgyRD6VzYycTQdSWhhSHQJbQZ.jpg",
            ),

            const SizedBox(height: 20),

            // Extra details
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Contact Information",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text("Phone: +63 912 345 6789"),
                    Text("Address: 123 Bike Street, Manila, Philippines"),
                    SizedBox(height: 16),
                    Text("About Me",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                      "Cycling enthusiast and bike rental service provider. "
                      "Passionate about eco-friendly transport and helping people "
                      "explore the city on two wheels.",
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Booking history (dummy for now)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Recent Bookings",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    ListTile(
                      leading: Icon(Icons.directions_bike),
                      title: Text("Mountain King"),
                      subtitle: Text("Booked on Sept 20, 2025"),
                    ),
                    ListTile(
                      leading: Icon(Icons.directions_bike),
                      title: Text("EcoRide"),
                      subtitle: Text("Booked on Sept 15, 2025"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
