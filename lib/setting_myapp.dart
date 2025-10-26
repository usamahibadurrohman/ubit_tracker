// SettingPage

import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'main.dart';

class SettingMyappPage extends StatefulWidget {
  final Function(ThemeMode) changeTheme;
  const SettingMyappPage({super.key, required this.changeTheme});

  @override
  State<SettingMyappPage> createState() => _SettingMyappPageState();
}

class _SettingMyappPageState extends State<SettingMyappPage> {
  bool _isLoading = false;

  Future<void> _updateThemePreference(ThemeMode mode) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final userId = supabase.auth.currentUser!.id;
      final themeString = mode == ThemeMode.dark ? 'dark' : 'light';

      final updateData = {'theme_preference': themeString};

      await supabase.from('profiles').update(updateData).eq('id', userId);

      if (mounted) {
        widget.changeTheme(mode);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              "Tema berhasil diubah menjadi ${themeString == 'dark' ? "gelap" : "Terang"}"),
          backgroundColor: AppTheme.successColor,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal Menyimpanpreferensi tema: ${e.toString()}"),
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
    final currenMode =
        theme.brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tema aplikasi",
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(
              height: 16,
            ),
            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () => _updateThemePreference(ThemeMode.light),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currenMode == ThemeMode.light
                            ? theme.colorScheme.primary
                            : theme.colorScheme.surface,
                        foregroundColor: currenMode == ThemeMode.light
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text("Terang"),
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () => _updateThemePreference(ThemeMode.dark),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currenMode == ThemeMode.dark
                            ? theme.colorScheme.primary
                            : theme.colorScheme.surface,
                        foregroundColor: currenMode == ThemeMode.dark
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text("Gelap"),
                    ),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class SettingMyappPage extends StatelessWidget {
//   final Function(ThemeMode) changeTheme;
//   const SettingMyappPage({super.key, required this.changeTheme});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Pengaturan"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Tema App",
//               style: theme.textTheme.headlineSmall,
//             ),
//             const SizedBox(
//               height: 8,
//             ),
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => changeTheme(ThemeMode.light),
//                     child: const Text("Terang"),
//                   ),
//                 ),
//                 const SizedBox(
//                   width: 16,
//                 ),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => changeTheme(ThemeMode.dark),
//                     child: const Text("Gelap"),
//                   ),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
