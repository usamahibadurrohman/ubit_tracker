// auth_screen_page.dart
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ubittracker/lupa_password.dart';
import 'dynamic_background.dart';
import 'main.dart';
import 'app_theme.dart';

class LoginPage extends StatefulWidget {
  final Function(ThemeMode) changeTheme;
  const LoginPage({super.key, required this.changeTheme});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isSecure = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Email dan Password tidak boleh kosong"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await supabase.auth.signInWithPassword(
          email: email,
          password:
              password); // disini kan, tapi disini dari tadi sudah ada email dan password
    } on AuthException catch (e) {
      if (mounted) {
        String errorMessage = "Login gagal: Email atau password salah";
        if (e.message.contains('Email not confirmed')) {
          errorMessage =
              "Akun belum aktif, silahkan cek email untuk verifikasi";
        } else if (e.message.contains('Invalid login credentials')) {
          errorMessage = "Login gagal: email atau password salah";
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(errorMessage),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = "Terjadi kesalahan.";
        if (e.toString().contains('SocketException') ||
            e.toString().contains('HandshakeException')) {
          errorMessage = "Koneksi Internet bermasalah. Silahkan coba lagi";
        } else {
          errorMessage = "Terjadi kesalahan ${e.toString()}";
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(errorMessage),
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
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(children: [
        const DynamicBackground(),
        Center(
          child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(Icons.track_changes,
                          size: 80, color: theme.colorScheme.onSurface),
                      const SizedBox(
                        height: 40,
                      ),
                      Text("Selamat Datang kembali",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface)),
                      const SizedBox(
                        height: 8,
                      ),
                      Text("Login Untuk Melanjutkan kebiasaan baikmu!",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withOpacity(0.8))),
                      const SizedBox(
                        height: 40,
                      ),

                      // email field
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyle(color: theme.colorScheme.onSurface),
                        decoration: InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color:
                                  theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.3))),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.3))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.3)))),
                        enabled: !_isLoading,
                      ),
                      const SizedBox(
                        height: 16,
                      ),

                      // password field
                      TextField(
                        controller: _passwordController,
                        obscureText: _isSecure,
                        style: TextStyle(color: theme.colorScheme.onSurface),
                        decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: TextStyle(
                                color: theme.colorScheme.onSurface
                                    .withOpacity(0.7)),
                            prefixIcon: Icon(Icons.lock_outline,
                                color: theme.colorScheme.onSurface
                                    .withOpacity(0.7)),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.3))),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.3))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                    color: theme.colorScheme.primary)),
                            suffixIcon: IconButton(
                              color:
                                  theme.colorScheme.onSurface.withOpacity(0.7),
                              onPressed: () =>
                                  setState(() => _isSecure = !_isSecure),
                              icon: Icon(_isSecure
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                            )),
                        enabled: !_isLoading,
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const LupaPasswordPage()));
                            },
                            child: const Text(
                              "Lupa Password",
                              style: TextStyle(color: Colors.blueAccent),
                            )),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      // Login Button
                      ElevatedButton(
                        // Jika sedang loading, tombol tidak bisa ditekan. Jika tidak, jalankan _handleLogin
                        onPressed: _isLoading ? null : _handleLogin,

                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12))),

                        // Jika sedang loading, tampilkan ikon berputar. Jika tidak, tampilkan teks
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2)
                            : const Text("LOGIN"),
                      ),
                      const SizedBox(
                        height: 12,
                      ),

                      // Navigasi ke Register
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Belum Punya akun?",
                            style:
                                TextStyle(color: theme.colorScheme.onSurface),
                          ),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const RegisterPage()));
                              },
                              child: Text(
                                "Daftar sekarang",
                                style:
                                    TextStyle(color: theme.colorScheme.primary),
                              ))
                        ],
                      )
                    ],
                  ),
                ),
              )),
        ),
      ]),
    );
  }
}

// ===================================================================================
// register page
// ==================================================================================
// ====================================================================================
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isSecurePassword = true;
  bool _isSecureConfirmPassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Harap isi semua kolom!"),
        backgroundColor: AppTheme.destrctiveColor,
      ));
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Password dan Konfirmasi Password tidak cocok!"),
        backgroundColor: AppTheme.destrctiveColor,
      ));
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await supabase.auth.signUp(
          email: email, password: password, data: {'username': username});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content:
              Text("Registrasi berhasil! Silahkan Cek email untuk verifikasi."),
          backgroundColor: AppTheme.successColor,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Terjadi Error: ${e.toString()}."),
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

    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text("Registrasi berhasil! Silahkan Login."),
    //   backgroundColor: Colors.greenAccent,
    // ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Buat Akun Baru"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(children: [
        const DynamicBackground(),
        Center(
          child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24.0, 80.0, 24.0, 24.0),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 510),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      // Username Field
                      TextField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                            labelText: "Username",
                            prefixIcon: Icon(Icons.person_outline)),
                      ),
                      const SizedBox(
                        height: 16,
                      ),

                      // email field
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                            labelText: "EMail",
                            prefixIcon: Icon(Icons.email_outlined)),
                      ),
                      const SizedBox(
                        height: 16,
                      ),

                      // Password field
                      TextField(
                        controller: _passwordController,
                        obscureText: _isSecurePassword,
                        decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                                onPressed: () => setState(() =>
                                    _isSecurePassword = !_isSecurePassword),
                                icon: Icon(_isSecurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility))),
                      ),
                      const SizedBox(
                        height: 16,
                      ),

                      // confirm password field
                      TextField(
                        controller: _confirmPasswordController,
                        obscureText: _isSecureConfirmPassword,
                        decoration: InputDecoration(
                            labelText: "Konfirmasi Password",
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                                onPressed: () => setState(() =>
                                    _isSecureConfirmPassword =
                                        !_isSecureConfirmPassword),
                                icon: Icon(_isSecureConfirmPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility))),
                      ),
                      const SizedBox(
                        height: 40,
                      ),

                      // Yang dibawah ini adalah nanti alternatif

                      // ElevatedButton(
                      //   onPressed: () {},
                      //   style: ElevatedButton.styleFrom(
                      //     padding: const EdgeInsets.symmetric(vertical: 16),
                      //   ),
                      //   child: const Text("Daftar"),
                      // ),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                            onPressed: _isLoading ? null : _handleRegister,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  )
                                : const Text("REGISTER")),
                      ),
                      const SizedBox(
                        height: 12,
                      ),

                      // Tombol kembali ke halaman login
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Sudah Punya akun?"),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Login"))
                        ],
                      )
                    ],
                  ),
                ),
              )),
        ),
      ]),
    );
  }
}
