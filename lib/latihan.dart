import 'package:flutter/material.dart';

// void main() {
//   runApp(const LatihanApp());
// }

class LatihanApp extends StatelessWidget {
  const LatihanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'aseli',
      home: Latihan(),
    );
  }
}

class Latihan extends StatelessWidget {
  const Latihan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Expanded(
              child: Row(
                children: [
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(24)),
                    child: Image.network(
                      'https://picsum.photos/seed/dua/400/200',
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  const Text(
                    "Ini adalah Text disamping border",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          )
        ],
      )),
    );
  }
}
