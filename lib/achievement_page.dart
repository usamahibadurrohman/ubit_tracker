import 'package:flutter/material.dart';

class AchievementPage extends StatelessWidget {
  const AchievementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            Text("Hai, ini adalah halaman achievement"
                "disinilah streak dan hasil yang telah kamu usahakan akan ditampilkan")
          ],
        ),
      ),
    );
  }
}
