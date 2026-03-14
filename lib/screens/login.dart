import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:yumly_new/screens/signupp.dart';
import '';
import 'forget_pw.dart';
import 'home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isEmailValid = false;
  bool _isPasswordValid = false;

  void _updateFieldState() {
    setState(() {
      _isEmailValid = _isValidEmail(_emailController.text);
      _isPasswordValid = _passwordController.text.length >= 8;
    });
  }

  bool _isValidEmail(String email) {
    return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#\$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}").hasMatch(email);
  }

  Future<void> _signInUser() async {
    try {
      final String email = _emailController.text.trim();
      final String password = _passwordController.text.trim();
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Home()));
    } on FirebaseAuthException catch (e) {
      String message = e.code == 'user-not-found'
          ? 'No user found for that email.'
          : e.code == 'wrong-password'
              ? 'Wrong password provided.'
              : e.message ?? 'An error occurred.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Home()));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google sign-in failed')));
    }
  }

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_updateFieldState);
    _passwordController.addListener(_updateFieldState);
  }

  @override
  void dispose() {
    _emailController.dispose();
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
              Center(child: Image.asset('assets/images/yumly-logo22.png', height: 120)),
              const Center(child: Text('Welcome', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
              const SizedBox(height: 10),
              const Center(child: Text('Sign In to continue!', style: TextStyle(fontSize: 16, color: Colors.grey))),
              const SizedBox(height: 18),
              const Text('Email Address'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.email, color: Color(0xFFEBA434)),
                  hintText: 'yumly@gmail.com',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey), // Normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused
                  ),
                  suffixIcon: _isEmailValid
                      ? const Icon(Icons.check_circle, color: Color(0xFFEBA434))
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
                  prefixIcon: const Icon(Icons.lock, color: Color(0xFFEBA434)),
                  hintText: '•••••••',
                  hintStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey), // Normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused
                  ),
                  suffixIcon: _isPasswordValid
                      ? const Icon(Icons.check_circle, color: Color(0xFFEBA434))
                      : null,
                ),
              ),
              const SizedBox(height: 25),
              // Forget Password link
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ForgetPw()));
                },
                child: Text("Forget Password?", style: TextStyle(fontSize: 16, color: Color(0xFFEBA434))),
              ),
              const SizedBox(height: 25),
              _buildLoginButton(),
              const SizedBox(height: 20),
              _buildGoogleSignInButton(),
              const SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen()));
                  },
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 15, color: Colors.black),
                      children: [
                        TextSpan(text: "Don't have an account?  ", style: TextStyle(color: Colors.black)),
                        TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(color: Color(0xFFEBA434), fontWeight: FontWeight.bold),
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


  Widget _buildTextField(TextEditingController controller, String label, IconData icon, bool isPassword, bool isValid) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFEBA434)),
        hintText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFEBA434), width: 2.0)),
        suffixIcon: isValid ? const Icon(Icons.check_circle, color: Color(0xFFEBA434)) : null,
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: (_isEmailValid && _isPasswordValid)
            ? () async {
                await _signInUser();
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFEBA434), // Theme color
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'LOGIN',
          style: TextStyle(color: Colors.white, fontSize: 16), // White text
        ),
      ),
    );
  }

  Widget _buildGoogleSignInButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _signInWithGoogle,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: const BorderSide(color: Colors.grey),
        ),
        icon: Image.asset(
          'assets/images/google icon.png', // Update with your asset path
          height: 24,
          width: 24,
        ),
        label: const Text(
          'Sign in with Google',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),
    );
  }
}
