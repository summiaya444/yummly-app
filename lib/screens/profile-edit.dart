import 'package:flutter/material.dart';

class ProfileEdit extends StatefulWidget {
  const ProfileEdit({super.key});

  @override
  State<ProfileEdit> createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _contactController = TextEditingController();

  bool _obscurePassword = true;
  bool _isEmailValid = false;

  void _validateEmail(String value) {
    setState(() {
      _isEmailValid = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+$").hasMatch(value);
    });
  }

  Widget _customTextFormField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
    bool isValid = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword && _obscurePassword,
      onChanged: isPassword ? null : _validateEmail,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon, color: Color(0xFFEBA434)),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0),
        ),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility : Icons.visibility_off,
            color: Color(0xFFEBA434),
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        )
            : isValid
            ? Icon(Icons.check_circle, color: Color(0xFFEBA434))
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Profile', style: TextStyle(fontSize: 18, color: Colors.black)),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 25),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.black, size: 25),
          ),
        ],
        shadowColor: Colors.transparent,
        backgroundColor: Color(0xFFEBA434),
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 260,
            child: Stack(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                    backgroundColor: Colors.grey[300],
                  ),
                ),
                Positioned(
                  bottom: 55,
                  right: 140,
                  child: GestureDetector(
                    onTap: () => print('Edit profile picture'),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFFEBA434),
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black26, offset: Offset(2, 2))],
                      ),
                      padding: const EdgeInsets.all(7),
                      child: Icon(Icons.edit, size: 18, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  top: 205,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text('Person Name',
                        style: TextStyle(fontSize: 20, color: Colors.black)),
                  ),
                ),
                Positioned(
                  top: 230,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text("username",
                        style: TextStyle(fontSize: 18, color: Colors.black54)),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text('My Details', style: TextStyle(fontSize: 22, color: Colors.black)),
                  const SizedBox(height: 20),
                  _customTextFormField(
                    controller: _emailController,
                    hintText: 'yumly@gmail.com',
                    prefixIcon: Icons.email,
                    isValid: _isEmailValid,
                  ),
                  const SizedBox(height: 15),
                  _customTextFormField(
                    controller: _passwordController,
                    hintText: 'Enter password',
                    prefixIcon: Icons.lock_open_outlined,
                    isPassword: true,
                  ),
                  const SizedBox(height: 15),
                  _customTextFormField(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm password',
                    prefixIcon: Icons.lock_open_outlined,
                    isPassword: true,
                  ),
                  const SizedBox(height: 15),
                  _customTextFormField(
                    controller: _fullNameController,
                    hintText: 'Enter Full Name',
                    prefixIcon: Icons.person,
                  ),
                  const SizedBox(height: 15),
                  _customTextFormField(
                    controller: _contactController,
                    hintText: 'Enter contact no',
                    prefixIcon: Icons.phone,
                  ),
                  const SizedBox(height: 20),
                ElevatedButton(
            style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFEBA434), // Yellow button
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 50),
          ),
      onPressed: () {},
      child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 16)),
    ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
