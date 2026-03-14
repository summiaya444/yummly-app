import 'package:flutter/material.dart';
import 'package:yumly_new/screens/location.dart';
import 'package:yumly_new/screens/verify_phone_no.dart';

class PhoneNo extends StatefulWidget {
  const PhoneNo({super.key});

  @override
  State<PhoneNo> createState() => _PhoneNoState();
}

class _PhoneNoState extends State<PhoneNo> {
  final _phoneController = TextEditingController();
  bool _isPhoneValid = false;

  void _updateFieldState() {
    setState(() {
      _isPhoneValid = _phoneController.text.length >= 10;
    });
  }

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_updateFieldState);
  }

  @override
  void dispose() {
    _phoneController.dispose();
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
                    'assets/images/phone-no-pg.png',
                    height: 120,
                  ),
                ),
                const SizedBox(height: 30),
                const Center(
                  child: Text(
                    'Enter Your Phone Number',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'We will send you a confirmation code',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 40),
                const Text('Phone number'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.phone,color: Color(0xFFEBA434),),
                    hintText: '+2 (839) 923 0039',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey), // Normal state
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused

                    ),
                    suffixIcon: _isPhoneValid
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
                    onPressed: _isPhoneValid ? () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VerifyPhoneScreen()));
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEBA434),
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

