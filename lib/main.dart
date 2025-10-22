// main || halaman login
import 'package:flutter/material.dart';
// import 'package:login_page/hal2.dart';
import 'app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_screen_page.dart';
import 'main_layout.dart';
import 'dart:async';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Wajib ada untuk inisialisasi

  await Supabase.initialize(
    url: 'https://akrsdeoeewluqpsejztk.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFrcnNkZW9lZXdsdXFwc2VqenRrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAyNDU2ODUsImV4cCI6MjA3NTgyMTY4NX0.R51WFhSxYAb6YiIQxf0dBi0SEB9BgaCQ2tl_qa66Zn4',
  );

  await Future.delayed(const Duration(milliseconds: 1500));

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void changeTheme(ThemeMode themeMode) {
    if (_themeMode != themeMode) {
          setState(() {
        _themeMode = themeMode;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ubit Tracker',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: LoginPage(
        changeTheme: changeTheme,
      ),
    );
  }
}
// class Authhandler extends StatefulWidget {
//   final Function(ThemeMode) changeTheme;
//   const Authhandler({super.key, required this.changeTheme});

//   @override
//   State<Authhandler> createState() => _AuthhandlerState();
// }

// class _AuthhandlerState extends State<Authhandler> {
//   User? _user;
//   bool isLoadingProfile = true;
//   String _initialUsername = 'Pengguna';
//   String initialEmail = '';

//   @override
//   void initState() {
//     super.initState();
//     _checkinitialSession();

//     supabase.auth.onAuthStateChange.listen(data)
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

// class AuthPage extends StatefulWidget {
//   final Function(ThemeMode) changeTheme;
//   const AuthPage({super.key, required this.changeTheme});

//   @override
//   State<AuthPage> createState() => _AuthPageState();
// }

// class _AuthPageState extends State<AuthPage> {
//   bool isLogin = true;

//   // controller untuk form login
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   bool isSecure = true;

//   void toggleAuthMode(bool newIsLoginValue) {
//     setState(() {
//       isLogin = newIsLoginValue;
//     });
//   }

//   @override
//   void dispose() {
//     usernameController.dispose();
//     emailController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage("assets/images/background.png"),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             child: SafeArea(
//               child: Container(
//                 constraints: const BoxConstraints(maxWidth: 500),
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(
//                       height: 40,
//                       child: AnimatedTextKit(
//                         key: ValueKey<bool>(isLogin),
//                         animatedTexts: [
//                           TyperAnimatedText(
//                             isLogin ? "Welcome Back" : "Create An Account",
//                             textStyle: theme.textTheme.headlineMedium
//                                 ?.copyWith(fontWeight: FontWeight.bold),
//                             speed: const Duration(milliseconds: 120),
//                           ),
//                         ],
//                         totalRepeatCount: 1,
//                         isRepeatingAnimation: false,
//                       ),
//                     ),
//                     const SizedBox(height: 40),
//                     CustomToggleBar(isLogin: isLogin, onToggle: toggleAuthMode),
//                     const SizedBox(height: 40),
//                     if (!isLogin)
//                       TextField(
//                         controller: usernameController,
//                         style: TextStyle(color: theme.colorScheme.onSurface),
//                         decoration: InputDecoration(
//                           labelText: "Username",
//                           labelStyle:
//                               TextStyle(color: theme.colorScheme.onSurface),
//                           filled: true,
//                           fillColor: theme.colorScheme.surface.withOpacity(0.1),
//                           border: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(12)),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                     if (!isLogin) const SizedBox(height: 16),
//                     TextField(
//                       controller: emailController,
//                       style: TextStyle(color: theme.colorScheme.onSurface),
//                       decoration: InputDecoration(
//                         labelText: "Email",
//                         labelStyle:
//                             TextStyle(color: theme.colorScheme.onSurface),
//                         filled: true,
//                         fillColor: theme.colorScheme.surface.withOpacity(0.1),
//                         border: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     TextField(
//                       obscureText: isSecure ? true : false,
//                       controller: passwordController,
//                       style: TextStyle(color: theme.colorScheme.onSurface),
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         labelStyle: TextStyle(
//                             color:
//                                 theme.colorScheme.onSurface.withOpacity(0.7)),
//                         filled: true,
//                         fillColor: theme.colorScheme.surface.withOpacity(0.1),
//                         border: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                           borderSide: BorderSide.none,
//                         ),
//                         suffixIcon: IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 isSecure = !isSecure;
//                               });
//                             },
//                             icon: isSecure == true
//                                 ? const Icon(Icons.visibility_off)
//                                 : const Icon(Icons.visibility)),
//                       ),
//                     ),
//                     const SizedBox(height: 40),
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           final username = isLogin
//                               ? emailController.text
//                               : usernameController.text;
//                           final email = emailController.text.trim();
//                           final password = passwordController.text;
//                           String usernameToPass;
//                           bool canNavigate = false;

//                           if (isLogin) {
//                             canNavigate = email.isNotEmpty &&
//                                 password.isNotEmpty &&
//                                 email.contains("@");

//                             // proses username dari email
//                             if (canNavigate) {
//                               usernameToPass = email.split("@")[0];
//                             } else {
//                               usernameToPass = '';
//                             }
//                           } else {
//                             // validasi untuk register
//                             usernameToPass = usernameController.text.trim();
//                             canNavigate = usernameToPass.isNotEmpty &&
//                                 email.isNotEmpty &&
//                                 email.contains("@");
//                           }

//                           if (canNavigate) {
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => MainLayout(
//                                       changeTheme: widget.changeTheme,
//                                       textUsername: usernameToPass,
//                                       textEmail: email)),
//                             );
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text(
//                                   "Harap isi semua field dengan benar.",
//                                 ),
//                               ),
//                             );
//                           }
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: theme.colorScheme.primary,
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: Text(
//                           isLogin ? "LOGIN" : "REGISTER",
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 12,
//                     ),
//                     TextButton(
//                         onPressed: () {
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) =>
//                                       const LupaPasswordPage()));
//                         },
//                         child: const Text("Lupa Password"))
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // custom toogle bar
// class CustomToggleBar extends StatelessWidget {
//   final bool isLogin;
//   final Function(bool) onToggle;

//   const CustomToggleBar({
//     super.key,
//     required this.isLogin,
//     required this.onToggle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         double availableWidth = constraints.maxWidth;

//         double toggleWidth = availableWidth * 0.7;

//         return Container(
//           width: toggleWidth * 0.7,
//           height: 50,
//           decoration: BoxDecoration(
//             color: theme.scaffoldBackgroundColor,
//             borderRadius: BorderRadius.circular(18),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.4),
//                 spreadRadius: 1,
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Stack(
//             children: [
//               AnimatedPositioned(
//                 duration: const Duration(milliseconds: 460),
//                 curve: Curves.easeOut,
//                 left: isLogin ? 0 : (toggleWidth * 0.7) / 2,
//                 right: isLogin ? (toggleWidth * 0.7) / 2 : 0,
//                 top: 0,
//                 bottom: 0,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.primary,
//                     borderRadius: BorderRadius.circular(18),
//                   ),
//                 ),
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       behavior: HitTestBehavior.opaque,
//                       onTap: () => onToggle(true),
//                       child: Center(
//                         child: Text(
//                           "Login",
//                           style: TextStyle(
//                             color: isLogin
//                                 ? theme.colorScheme.onPrimary
//                                 : theme.colorScheme.onSurface,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: GestureDetector(
//                       behavior: HitTestBehavior.opaque,
//                       onTap: () => onToggle(false),
//                       child: Center(
//                         child: Text(
//                           "Register",
//                           style: TextStyle(
//                             color: !isLogin
//                                 ? theme.colorScheme.onPrimary
//                                 : theme.colorScheme.onSurface,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
