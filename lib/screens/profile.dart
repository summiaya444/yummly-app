import 'package:flutter/material.dart';
import 'package:yumly_new/screens/favorites.dart';
import 'package:yumly_new/screens/location-save.dart';
import 'package:yumly_new/screens/login.dart';
import 'package:yumly_new/screens/payment.dart';
import 'package:yumly_new/screens/profile-edit.dart';
import 'package:yumly_new/screens/vouchers.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Dummy user details
  String firstName = "John";
  String lastName = "Doe";
  String email = "johndoe@example.com";
  String phone = "123-456-7890";
  String address = "123 Main St, City";
  String paymentMethod = "Credit Card";

  @override
  Widget build(BuildContext context) {
    String fullName = "$firstName $lastName".trim();
    String handle = "@${email.split('@')[0]}";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFEBA434),
        elevation: 0,
        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            children: [
              // Profile Picture & Info
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey[300],
                    child: Text(
                      fullName.isNotEmpty ? fullName[0].toUpperCase() : "?",
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFEBA434),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fullName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          handle,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileEdit()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEB5757),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Edit Profile",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Profile Menu Items
              _buildMenuItem(
                icon: Icons.favorite,
                title: "Favourites",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Favorites()));

                },
              ),
              _buildMenuItem(
                icon: Icons.notifications,
                title: "Notifications",
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.payment,
                title: "Payment Method",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Payment()));

                },
              ),
              _buildMenuItem(
                icon: Icons.location_on,
                title: "Location",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SaveLocation()));
                },
              ),
              _buildMenuItem(
                icon: Icons.price_change,
                title: "Vouchers",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>TrainDetailsScreen()));
                },
              ),
              _buildMenuItem(
                icon: Icons.group,
                title: "About Us",
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.logout,
                title: "Log Out",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                },
              ),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }

  // Helper to build a menu item
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFEBA434)),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }

  // Helper to build a detail row
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "Not Provided",
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
