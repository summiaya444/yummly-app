import 'package:flutter/material.dart';
import 'package:yumly_new/screens/login.dart';
import 'package:yumly_new/screens/phone_no.dart';
import 'package:yumly_new/screens/verify.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isEmailValid = false;
  bool _isNameValid = false;
  bool _isPasswordValid = false;
  bool _isTermsAccepted = false;

  void _updateFieldState() {
    setState(() {
      _isEmailValid = _isValidEmail(_emailController.text);
      _isNameValid = _nameController.text.isNotEmpty;
      _isPasswordValid = _passwordController.text.length >= 8;
    });
  }

  bool _isValidEmail(String email) {
    return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}").hasMatch(email);
  }

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_updateFieldState);
    _nameController.addListener(_updateFieldState);
    _passwordController.addListener(_updateFieldState);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Image.asset(
                    'assets/images/yumly-logo22.png',
                    height: 120,
                  ),
                ),
                const Center(
                  child: Text(
                    'Getting started',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Create account to continue!',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 40),
                const Text('Email Address'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email,color:Color(0xFFEBA434)),
                    hintText: 'yumly@gmail.com',
                    hintStyle: TextStyle(color: Colors.grey),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey), // Normal state
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused

                    ),
                    suffixIcon: _isEmailValid
                        ? const Icon(
                      Icons.check_circle,
                      color: Color(0xFFEBA434),
                    )
                        : null,
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Full Name'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person,color: Color(0xFFEBA434)),
                    hintText: 'John Andreas',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey), // Normal state
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused

                    ),
                    suffixIcon: _isNameValid
                        ? const Icon(
                      Icons.check_circle,
                      color: Color(0xFFEBA434),
                    )
                        : null,
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Password (min. 8 characters)'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock,color:  Color(0xFFEBA434),),
                    hintText: '••••••••••••••',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey), // Normal state
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused

                    ),
                    suffixIcon: _isPasswordValid
                        ? const Icon(
                      Icons.check_circle,
                      color: Color(0xFFEBA434),
                    )
                        : null,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isTermsAccepted = !_isTermsAccepted;
                        });
                      },
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white),
                          color: _isTermsAccepted ? Color(0xFFEBA434) : Colors.grey,
                        ),
                        child: _isTermsAccepted
                            ? const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        )
                            : null,
                      ),
                    ),                    const SizedBox(width: 12),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 12, color: Colors.black),
                          children: [
                            TextSpan(text: 'By creating account, you agree to '),
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (_isEmailValid && _isNameValid && _isPasswordValid && _isTermsAccepted)
                        ? () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>PhoneNo()));
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEBA434),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'SIGN UP',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                    },
                    child:RichText(
                      text: const TextSpan(
                        style: TextStyle(fontSize: 15, color: Colors.black),
                        children: [
                          TextSpan(text: 'Already have an account?  ', style: TextStyle(color: Colors.black)),
                          TextSpan(
                            text: 'Sign In',
                            style: TextStyle(color: Color(0xFFEBA434),fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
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
