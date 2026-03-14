import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'location.dart'; // Ensure this is correctly imported

class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  bool _isOtpValid = false;
  bool _isPhoneValid = false;

  String? _verificationId;
  Timer? _timer;
  int _secondsRemaining = 0;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    _otpController.addListener(_updateOtpState);
    _phoneController.addListener(_updatePhoneState);
  }

  @override
  void dispose() {
    _otpController.dispose();
    _phoneController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _updateOtpState() {
    setState(() {
      _isOtpValid = _otpController.text.length == 6;
    });
  }

  void _updatePhoneState() {
    setState(() {
      _isPhoneValid = _phoneController.text.length == 11;
    });
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = 80;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  Future<void> _verifyPhoneNumber() async {
    if (!_isPhoneValid) {
      print('Invalid phone number entered.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 11-digit Pakistani number')),
      );
      return;
    }

    final String rawNumber = _phoneController.text.trim();
    String phoneNumber = rawNumber.startsWith('0')
        ? '+92${rawNumber.substring(1)}'
        : '+92$rawNumber';

    print('Attempting to send OTP to: $phoneNumber');

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: const Duration(seconds: 80),
        verificationCompleted: (PhoneAuthCredential credential) async {
          print('Verification auto-completed: Signing in...');
          await _auth.signInWithCredential(credential);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LocationScreen()),
          );
        },
        verificationFailed: (FirebaseAuthException e) {
          print('Verification failed: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Verification failed')),
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          print('OTP sent successfully! Verification ID: $verificationId');
          setState(() {
            _verificationId = verificationId;
          });
          _startCountdown();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('OTP has been sent to $phoneNumber')),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Code auto-retrieval timed out.');
          setState(() {
            _verificationId = verificationId;
          });
        },
      );
    } catch (e) {
      print('Error while sending OTP: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _verifyOTP() async {
    if (_verificationId == null) {
      print('No OTP request found. Ask user to request OTP first.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please request OTP first')),
      );
      return;
    }

    print('Verifying OTP: ${_otpController.text.trim()}');

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpController.text.trim(),
      );
      await _auth.signInWithCredential(credential);
      print('OTP verified successfully! User signed in.');

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LocationScreen()),
      );
    } catch (e) {
      print('Invalid OTP entered: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid OTP: $e')),
      );
    }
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset('assets/otp.png', height: 120)),
              const SizedBox(height: 20),
              const Center(
                child: Text('Verify Your Phone Number',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.number,
                maxLength: 11,
                decoration: InputDecoration(
                  hintText: 'e.g., 03001234567',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              ElevatedButton(
                onPressed: _isPhoneValid ? _verifyPhoneNumber : null,
                child: const Text('Send OTP'),
              ),
              TextFormField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  hintText: 'Enter OTP',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              ElevatedButton(
                onPressed: _isOtpValid ? _verifyOTP : null,
                child: const Text('Verify OTP'),
              ),
              TextButton(
                onPressed: _secondsRemaining == 0 ? _verifyPhoneNumber : null,
                child: Text(_secondsRemaining == 0 ? 'Resend OTP' : 'Resend in $_secondsRemaining sec'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
