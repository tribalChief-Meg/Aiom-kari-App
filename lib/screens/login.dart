// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:logger/logger.dart';
// import 'package:flutter/services.dart';


// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   LoginScreenState createState() => LoginScreenState();
// }

// class LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   final Logger logger = Logger(); // Logger for structured logging

//   bool _isLoading = false;


// //new code that was added here
//   @override
// void initState() {
//   super.initState();

//   // Make status bar and navigation bar match the background
//   SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//     statusBarColor: Colors.transparent,
//     statusBarIconBrightness: Brightness.light,
//     systemNavigationBarColor: Color(0xFFC9453E), // same as your background
//     systemNavigationBarIconBrightness: Brightness.light,
//   ));
// }
// //new code ends here  

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   // Function to handle login
//   Future<void> _loginUser() async {
//     final String email = _emailController.text.trim();
//     final String password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       _showError("Please enter both email and password.");
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final response = await http.post(
//         Uri.parse(
//             'http://10.0.2.2:5001/api/users/auth'), // Use 10.0.2.2 for Android emulator
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({'email': email, 'password': password}),
//       );

//       if (!mounted) return;

//       final data = jsonDecode(response.body);
//       logger.i('Response Status Code: ${response.statusCode}');
//       logger.i('Response Body: $data');

//       if (response.statusCode == 200) {
//         final String token = data['token'];
//         logger.i("Login successful, Token: $token");
//         Navigator.pushReplacementNamed(context, '/homescreen');
//       } else {
//         _showError(data['message'] ?? 'Login failed. Please try again.');
//       }
//     } catch (error) {
//       logger.e('Error during login: $error'); // Logging error
//       _showError("An error occurred. Please try again.");
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   void _showError(String message) {
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(message, style: const TextStyle(color: Colors.white)),
//           backgroundColor: Colors.black,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset:
//           true, // Ensures the content scrolls when keyboard appears
//       body: SafeArea(
//         child: Container(
//           decoration: const BoxDecoration(color: Color(0xFFC9453E)),
//           child: Center(
//             child: SingleChildScrollView(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   const Padding(
//                     padding: EdgeInsets.only(bottom: 30),
//                     child: Text(
//                       'Aiom-Kari',
//                       style: TextStyle(
//                         fontSize: 50,
//                         fontWeight: FontWeight.bold,
//                         fontFamily: 'DancingScript',
//                         color: Colors.black,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                   const Text(
//                     'Login',
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.bold,
//                       fontFamily: 'GideonRoman',
//                       color: Colors.white,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 40),

//                   // Email Input
//                   TextField(
//                     controller: _emailController,
//                     decoration: InputDecoration(
//                       hintText: 'E-mail',
//                       hintStyle: const TextStyle(
//                         color: Colors.white,
//                         fontFamily: 'GideonRoman',
//                         fontWeight: FontWeight.bold,
//                       ),
//                       filled: true,
//                       fillColor: const Color(0xFFFFFFFF).withAlpha(51),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide.none,
//                       ),
//                       prefixIcon: const Icon(Icons.email, color: Colors.white),
//                     ),
//                     style: const TextStyle(color: Colors.white),
//                   ),
//                   const SizedBox(height: 20),

//                   // Password Input
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: true,
//                     decoration: InputDecoration(
//                       hintText: 'Password',
//                       hintStyle: const TextStyle(
//                         color: Colors.white,
//                         fontFamily: 'GideonRoman',
//                         fontWeight: FontWeight.bold,
//                       ),
//                       filled: true,
//                       fillColor: const Color(0xFFFFFFFF).withAlpha(51),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide.none,
//                       ),
//                       prefixIcon: const Icon(Icons.lock, color: Colors.white),
//                     ),
//                     style: const TextStyle(color: Colors.white),
//                   ),
//                   const SizedBox(height: 40),

//                   // Login Button
//                   ElevatedButton(
//                     onPressed: _isLoading ? null : _loginUser,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.black,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     child: _isLoading
//                         ? const CircularProgressIndicator(color: Colors.white)
//                         : const Text('Login',
//                             style: TextStyle(color: Colors.white)),
//                   ),
//                   const SizedBox(height: 20),

//                   // Sign-Up Link
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pushNamed(context, '/signup');
//                     },
//                     child: const Text(
//                       'Don’t have an account? Sign up',
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:logger/logger.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';



class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final Logger logger = Logger(); // Logger for structured logging

  bool _isLoading = false;


//new code that was added here
  @override
void initState() {
  super.initState();

  // Make status bar and navigation bar match the background
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFFC9453E), // same as your background
    systemNavigationBarIconBrightness: Brightness.light,
  ));
}
//new code ends here  

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Function to handle login
  Future<void> _loginUser() async {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError("Please enter both email and password.");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse(
            'http://10.0.2.2:5001/api/users/auth'), // Use 10.0.2.2 for Android emulator
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (!mounted) return;

      final data = jsonDecode(response.body);
      logger.i('Response Status Code: ${response.statusCode}');
      logger.i('Response Body: $data');

     
     
     if (response.statusCode == 200) {
          final String token = data['token'];
          logger.i("Login successful, Token: $token");

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token); // ✅ ✅ ✅ Save token for later

            if (!mounted) return;

          Navigator.pushReplacementNamed(context, '/homescreen');
        }else {
        _showError(data['message'] ?? 'Login failed. Please try again.');
      }
    } catch (error) {
      logger.e('Error during login: $error'); // Logging error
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
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:
          true, // Ensures the content scrolls when keyboard appears
      body: Container(
          decoration: const BoxDecoration(color: Color(0xFFC9453E)),
          child: Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      'Aiom-Kari',
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'DancingScript',
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'GideonRoman',
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),

                  // Email Input
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: 'E-mail',
                      hintStyle: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'GideonRoman',
                        fontWeight: FontWeight.bold,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFFFFFFF).withAlpha(51),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.email, color: Colors.white),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 20),

                  // Password Input
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'GideonRoman',
                        fontWeight: FontWeight.bold,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFFFFFFF).withAlpha(51),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 40),

                  // Login Button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _loginUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Login',
                            style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 20),

                  // Sign-Up Link
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    child: const Text(
                      'Don’t have an account? Sign up',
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
