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
      home: Authhandler(changeTheme: changeTheme),
    );
  }
}

class Authhandler extends StatefulWidget {
  final Function(ThemeMode) changeTheme;
  const Authhandler({super.key, required this.changeTheme});

  @override
  State<Authhandler> createState() => _AuthhandlerState();
}

class _AuthhandlerState extends State<Authhandler> {
  User? _user;
  bool _isLoadingProfile = true;
  String _initialUsername = 'Pengguna';
  String _initialEmail = '';

  StreamSubscription? _authStateSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkInitialSession();
    });

    _authStateSubscription = supabase.auth.onAuthStateChange.listen((data) {
      final Session? session = data.session;
      _fetchUserProfile(session?.user);
    });
  }

  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }

  Future<void> _checkInitialSession() async {
    await Future.delayed(Duration.zero);
    final session = supabase.auth.currentSession;
    _fetchUserProfile(session?.user);
  }

  Future<void> _fetchUserProfile(User? user) async {
    if (!mounted) return;
    final bool userChanged = (_user?.id != user?.id);

    if (userChanged) {
      setState(() {
        _isLoadingProfile = true;
      });
    }

    if (user != null) {
      try {
        final profileResponse = await supabase
            .from('profiles')
            .select('username, theme_preference')
            .eq('id', user.id)
            .single();

        final username = profileResponse['username'] as String ?? "Pengguna";
        final themePref = profileResponse['theme_preference'] as String?;
        final initialThemeMode =
            (themePref == 'light') ? ThemeMode.light : ThemeMode.dark;

        widget.changeTheme(initialThemeMode);

        if (mounted) {
          setState(() {
            _user = user;
            _initialUsername = username;
            _initialEmail = user?.email ?? '';
            _isLoadingProfile = false;
          });
        }
      } catch (e) {
        print("AuthHandler: Error Fetching profile: $e");
        if (mounted) {
          setState(() {
            _user = null;
            _isLoadingProfile;
          });
        }
        await supabase.auth.signOut().catchError((singOutError) {
          print(
              "AuthHandler: Eror signin out after profile fetch failure: $singOutError");
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _user = null;
          _isLoadingProfile = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingProfile) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (_user != null) {
      return MainLayout(
          textUsername: _initialUsername,
          textEmail: _initialEmail,
          changeTheme: widget.changeTheme);
    } else {
      return LoginPage(changeTheme: widget.changeTheme);
    }
  }
}
