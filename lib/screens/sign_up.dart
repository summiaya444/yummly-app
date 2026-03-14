import 'package:flutter/material.dart';
import 'package:yumly_new/screens/register.dart';
import 'package:yumly_new/screens/start.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _passwordVisible = false;

  void _registerUser() {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("User registered: $email")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StartPg()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top:50.0),
                  child: Center(
                      child: Image.asset(
                        'assets/images/yumly-logo22.png', // Replace with your logo asset path
                        height: 140,
                      ),
                    ),
                  ),
                Center(
                  child: Text(
                    'SIGN UP',
                    style: TextStyle(
                      fontSize: 27,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Text('Email', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 5),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: 'Enter your email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Password', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 5),
                TextField(
                  controller: _passwordController,
                  obscureText: !_passwordVisible,
                  decoration: InputDecoration(
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _passwordVisible ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _passwordVisible = !_passwordVisible;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Text(
                      'Already a user? Login',
                      style: TextStyle(
                        fontSize: 15,
                        color: const Color(0xFFEBA434),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>Register()));},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEBA434),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Center(child: Text("OR",style: TextStyle(color: Colors.black,fontSize: 18),)),
                SizedBox(height: 20,),
                Container(
                  height:50,
                  decoration: BoxDecoration(color:Color(0xFF4AB0ED) ,borderRadius: BorderRadius.circular(20)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(height: 30,
                          decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(17)),
                          child: Image(image: AssetImage("assets/images/google icon.png"))),
                      SizedBox(width: 15
                        ,),
                      Text("Sign Up with Google",
                        style: TextStyle(fontSize: 18,color: Colors.white),),
                    ],
                  ),
                ),
              ],),
            ),



      ), );
  }
}
