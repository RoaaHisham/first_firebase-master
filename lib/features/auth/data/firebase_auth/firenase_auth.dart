// import 'package:firebase_auth/firebase_auth.dart';
//
// class FirebaseAuthMethods{
//
//   void login({required String email, required String password}) async {
//     if (_formKey.currentState!.validate()) {
//       setState(() {
//         isLoading = true;
//       });
//
//       try {
//         // 1. تسجيل الدخول عبر الفايربيس أولاً
//         UserCredential userCredential = await FirebaseAuth.instance
//             .signInWithEmailAndPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text.trim(),
//         );
//
//         // 2. لو نجح الفايربيس، بنكلم الـ API بتاعك
//         if (userCredential.user != null) {
//           await AuthApi().login(
//             email: _emailController.text.trim(),
//             password: _passwordController.text.trim(),
//           );
//
//           if (!mounted) return;
//
//           setState(() {
//             isLoading = false;
//           });
//
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Logged in successfully")),
//           );
//
//           // 3. بنروح للمين ورابر اللي هيفتح الهوم علطول
//           Navigator.of(context).pushReplacement(
//             MaterialPageRoute(
//               builder: (_) => const MainWrapper(),
//             ),
//           );
//         }
//       } catch (error) {
//         // لو حصل أي خطأ في الفايربيس (إيميل غلط / باسورد غلط) أو الـ API
//         setState(() {
//           isLoading = false;
//         });
//
//         if (!mounted) return;
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(error.toString())),
//         );
//       }
//     }
//   }
// }