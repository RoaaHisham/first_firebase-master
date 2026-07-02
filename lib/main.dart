import 'package:ecommerce_app_api_26/features/auth/presentation/screens/signup_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app_api_26/core/theme/app_theme.dart';

import 'firebase_options.dart';

Future<void> main() async {
  //      بنتأكد إن كل حاجة شغالة
  WidgetsFlutterBinding.ensureInitialized();
  // firebase 1
   await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
   );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const SignupScreen(),
    );
  }
}
