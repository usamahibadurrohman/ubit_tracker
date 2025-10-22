// lupapasswordpage
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LupaPasswordPage extends StatefulWidget {
  const LupaPasswordPage({super.key});

  @override
  State<LupaPasswordPage> createState() => _LupaPasswordPageState();
}

class _LupaPasswordPageState extends State<LupaPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handlePasswordReset() async {
    final email = _emailController.text.trim();

    if (email.isEmpty || !email.contains("@")) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Harap Masukkan alamat email yang valid"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await supabase.auth.resetPasswordForEmail(email);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              "Link reset password terikirim ke $email. silahkan cek inbox (dan folder spam)."),
          backgroundColor: AppTheme.successColor,
        ));

        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) Navigator.pop(context);
        });
      }
    } on AuthException catch (e) {
      if (mounted) {
        String errorMessage = "Gagal mengirim email reset: ${e.message}";
        if (e.message.contains('User not found') || e.statusCode == "404") {
          errorMessage = "Email tidak terdafta.";
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(errorMessage),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Terjadi kesalahan: ${e.toString()}"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lupa Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Masukkan email akun anda untuk menerima link password",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(
              height: 24,
            ),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder()),
              enabled: !_isLoading,
            ),
            const SizedBox(
              height: 24,
            ),
            ElevatedButton(
                onPressed: _isLoading ? null : _handlePasswordReset,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text("Kirim link lupa password"))
          ],
        ),
      ),
    );
  }
}

// // lupa password page
// import 'package:flutter/material.dart';

// class LupaPasswordPage extends StatelessWidget {
//   const LupaPasswordPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text("halaman lupa password"),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const TextField(
//                 style: TextStyle(color: Colors.white),
//                 decoration: InputDecoration(labelText: "email", filled: true),
//               ),
//               const SizedBox(
//                 height: 16,
//               ),
//               ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: const Text("kirim recovery"))
//             ],
//           ),
//         ));
//   }
// }
