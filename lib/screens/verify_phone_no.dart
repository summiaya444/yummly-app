import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'; // For kIsWeb check
import 'location.dart';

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
  int _secondsRemaining = 0; // Countdown seconds

  @override
  void initState() {
    super.initState();

    // COMMENT OUT THIS LINE IF YOU WANT REAL SMS:
    // If you keep it, it will disable reCAPTCHA and you won't get a real OTP.
    if (!kIsWeb) {
      //FirebaseAuth.instance.setSettings(appVerificationDisabledForTesting: true);
    }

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

  /// Starts an 80-second countdown timer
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

  /// Initiates phone number verification
  Future<void> _verifyPhoneNumber() async {
    if (!_isPhoneValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 11-digit Pakistani number (e.g., 03001234567)')),
      );
      return;
    }

    // Example: user enters "03001234567" (11 digits including leading zero).
    // We'll remove the leading zero and add +92. So final becomes +923001234567
    final String rawNumber = _phoneController.text.trim(); // e.g. "03001234567"
    String phoneNumber;

    // If it starts with '0' and length is 11, we remove the '0'
    if (rawNumber.startsWith('0') && rawNumber.length == 11) {
      phoneNumber = '+92${rawNumber.substring(1)}';
    } else {
      // Fallback: assume user typed 11 digits but not starting with '0'
      // or typed 10 digits (e.g. 3001234567). You might want more robust checks.
      phoneNumber = '+92$rawNumber';
    }

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: const Duration(seconds: 80),
        verificationCompleted: (PhoneAuthCredential credential) async {
          // This can happen automatically on Android
          await FirebaseAuth.instance.signInWithCredential(credential);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LocationScreen()),
          );
        },
        verificationFailed: (FirebaseAuthException e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Verification failed')),
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          setState(() {
            _verificationId = verificationId;
          });
          _startCountdown();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('OTP has been sent to $phoneNumber')),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          setState(() {
            _verificationId = verificationId;
          });
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  /// Verifies the 6-digit OTP
  Future<void> _verifyOTP() async {
    if (_verificationId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please request OTP first')),
      );
      return;
    }
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpController.text.trim(),
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LocationScreen()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Invalid OTP')),
      );
    }
  }

  /// Resends OTP
  Future<void> _resendOTP() async {
    await _verifyPhoneNumber();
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
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset('assets/images/otp.png', height: 120)),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Verify Your Phone Number',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Enter the 6-digit code sent to your phone',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Verification Code (6 digits)'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: InputDecoration(
                    hintText: 'Enter OTP',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFEBA434), width: 2.0),
                    ),
                    suffixIcon: _isOtpValid
                        ? const Icon(Icons.check_circle, color: Color(0xFFEBA434))
                        : null,
                  ),
                ),
                if (_secondsRemaining > 0)
                  Center(
                    child: Text('Time remaining: $_secondsRemaining seconds'),
                  ),
                TextButton(
                  onPressed: _resendOTP,
                  child: const Text(
                    'Resend Code',
                    style: TextStyle(fontSize: 16, color: Color(0xFFEBA434)),
                  ),
                ),
                const SizedBox(height: 225),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>LocationScreen()));},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEBA434),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'VERIFY',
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
