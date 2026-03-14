import 'package:flutter/material.dart';
import 'package:yumly_new/screens/forget_pw.dart';
import 'package:yumly_new/screens/home.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final _locationController = TextEditingController();
  bool _isLocationValid = false;

  void _updateFieldState() {
    setState(() {
      _isLocationValid = _locationController.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    _locationController.addListener(_updateFieldState);
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/delivery-pg.png',
                    height: 140,
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Enter Your Location',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'We need your location to proceed',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 40),
                const Text('Location'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _locationController,
                  keyboardType: TextInputType.streetAddress,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.location_on,color:Color(0xFFEBA434)),
                    hintText: 'Enter your location',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey), // Normal state
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused

                    ),
                    suffixIcon: _isLocationValid
                        ? const Icon(
                      Icons.check_circle,
                      color: Color(0xFFEBA434),
                    )
                        : null,
                  ),
                ),
                const SizedBox(height: 260),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLocationValid ? () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:Color(0xFFEBA434),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'NEXT',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

