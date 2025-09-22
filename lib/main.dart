// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart'; // ✅ Import for status bar customization
// import 'screens/login.dart'; // Import the login screen
// import 'screens/signup.dart'; // Import the sign-up screen
// import 'screens/homescreen.dart'; // Import the home screen
// import 'screens/burgermenu.dart';
// // import 'screens/otpscreen.dart';
// void main() {
//   // ✅ Set status bar color to match the red header
//   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//     statusBarColor: Color(0xFFC9453E), // Same red as header
//     statusBarIconBrightness: Brightness.light, // Light icons for contrast
//   ));

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false, // ✅ Hide debug banner
//       title: 'Flutter App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue, // Theme color
//       ),
//       initialRoute: '/', // Start with LoginScreen
//       routes: {
//         '/': (context) => const LoginScreen(), // Login screen
//         '/signup': (context) => const SignUpScreen(), // Sign-up screen
//         '/homescreen': (context) => const HomeScreen(), // Home screen
//         '/burgermenu': (context) => const Burgermenu(), // Home screen
//         // '/OTPScreen' : (context) => const OTPScreen(emai)
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// import 'screens/login.dart';
// import 'screens/signup.dart';
// import 'screens/homescreen.dart';
// import 'screens/burgermenu.dart';
// import 'screens/otpscreen.dart';

// void main() {
//   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//     statusBarColor: Color(0xFFC9453E), // Red header color
//     statusBarIconBrightness: Brightness.light, // Light icons for better contrast
//   ));
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Aiom-Kari',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const LoginScreen(),
//         '/signup': (context) => const SignUpScreen(),
//         '/homescreen': (context) => const HomeScreen(),
//         '/burgermenu': (context) => const Burgermenu(),
//         '/verify-otp': (context) => const OTPScreen(email: ''),  // Update email dynamically during navigation
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'screens/login.dart';
// import 'screens/signup.dart';
// import 'screens/homescreen.dart';
// import 'screens/burgermenu.dart';
// import 'screens/otpscreen.dart';
// import 'screens/product_page.dart';

// void main() {
//   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//     statusBarColor: Color(0xFFC9453E),
//     statusBarIconBrightness: Brightness.light,
//   ));

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       initialRoute: '/',
//       onGenerateRoute: (settings) {
//         if (settings.name == '/OTPScreen') {
//           final String email = settings.arguments as String;
//           return MaterialPageRoute(
//             builder: (context) => OTPScreen(email: email),
//           );
//         }

//           if (settings.name == '/product') {
//           final String productId = settings.arguments as String;
//           return MaterialPageRoute(
//             builder: (context) => ProductPage(productId: productId), // ✅ Pass product ID
//           );
//         }

//         switch (settings.name) {
//           case '/':
//             return MaterialPageRoute(builder: (_) => const LoginScreen());
//           case '/signup':
//             return MaterialPageRoute(builder: (_) => const SignUpScreen());
//           case '/homescreen':
//             return MaterialPageRoute(builder: (_) => const HomeScreen());
//           case '/burgermenu':
//             return MaterialPageRoute(builder: (_) => const Burgermenu());
//           default:
//             return null;
//         }
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/login.dart';
import 'screens/signup.dart';
import 'screens/homescreen.dart';
import 'screens/burgermenu.dart';
import 'screens/otpscreen.dart';
import 'screens/product_page.dart';
//import 'services/cart_storage.dart';
//import 'screens/main_product.dart';
void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFFC9453E),
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter App',
      theme: ThemeData(
        useMaterial3: true, // ✅ Enables Material 3
        colorSchemeSeed: Colors.deepOrange, // ✅ Modern way to set colors
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/OTPScreen') {
          final String email = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => OTPScreen(email: email),
          );
        }

        // if (settings.name == '/product') {
        //   final String productId = settings.arguments as String;
        //   return MaterialPageRoute(
        //     builder: (context) =>
        //         Productpage(productId: productId), // ✅ Pass product ID
        //   );
        // }

        if (settings.name == '/product') {
          final args = settings.arguments;
          if (args is Map && args['productId'] is String) {
            return MaterialPageRoute(
              builder: (_) => Productpage(productId: args['productId'] as String),
              // keep the same arguments so product_page.dart can read `source`
              settings: RouteSettings(name: settings.name, arguments: args),
    )       ;
          }
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text('Invalid arguments for /product')),
            ),
          );
        }


        // if (settings.name == '/mainproduct') {
        //   final String productId = settings.arguments as String;
        //   return MaterialPageRoute(
        //     builder: (context) =>
        //         MainProduct(productId: productId), // ✅ Pass product ID
        //   );
        // }



        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/signup':
            return MaterialPageRoute(builder: (_) => const SignUpScreen());
          case '/homescreen':
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case '/burgermenu':
            return MaterialPageRoute(builder: (_) => const Burgermenu());
          default:
            return null;
        }
      },
    );
  }
}
