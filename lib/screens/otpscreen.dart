import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:logger/logger.dart';

class OTPScreen extends StatefulWidget {
  final String email;

  const OTPScreen({super.key, required this.email});

  @override
  OTPScreenState createState() => OTPScreenState();
}

class OTPScreenState extends State<OTPScreen> {
  final TextEditingController _otpController = TextEditingController();
  final Logger logger = Logger();
  bool _isLoading = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  // Function to handle OTP verification
  Future<void> verifyOTP() async {
    final otp = _otpController.text.trim();

    if (otp.isEmpty) {
      _showError("Please enter the OTP sent to your email.");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final url = Uri.parse('http://127.0.0.1:5001/api/users/verify-otp');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': widget.email, 'otp': otp}),
      );

      if (response.statusCode == 201) {
        logger.i("OTP verified successfully.");
        if (!mounted) return; // Guard against context usage after async

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account verified successfully!")),
        );
        Navigator.pushReplacementNamed(context, '/');
      } else {
        final data = jsonDecode(response.body);
        _showError(
            data['message'] ?? "Failed to verify OTP. Please try again.");
      }
    } catch (e) {
      logger.e("Error during OTP verification: $e");
      _showError("An error occurred. Please try again.");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return; // Guard against using context if widget is disposed
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: Color(0xFFC9453E)),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                Text(
                  'Enter the 6-digit OTP sent to ${widget.email}',
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // OTP Input Field
                TextField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 24, letterSpacing: 5, color: Colors.white),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: '------',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 24),
                    filled: true,
                    fillColor: const Color(0xFFFFFFFF).withAlpha(51),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // Verify OTP Button
                ElevatedButton(
                  onPressed: _isLoading ? null : verifyOTP,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Verify OTP',
                          style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 20),

                // Resend OTP (Placeholder)
                TextButton(
                  onPressed: () {
                    _showError("Resend OTP feature not implemented yet.");
                  },
                  child: const Text(
                    'Didn’t receive the OTP? Resend',
                    style: TextStyle(color: Colors.white),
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
