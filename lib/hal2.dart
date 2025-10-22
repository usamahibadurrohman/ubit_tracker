import 'package:flutter/material.dart';
import 'dart:math';

// template untuk judul
const TextStyle sectionTitleStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Color.fromARGB(255, 32, 68, 72),
  fontStyle: FontStyle.italic,
);

class SecondPage extends StatelessWidget {
  final String textUsername;
  final String textEmail;

  const SecondPage({super.key, required this.textUsername, required this.textEmail});

  // list pilihan untuk sapaan
  final List<String> greetings = const [
    "Hai",
    "Selamat Datang",
    "Apa Kabar",
    "Halo",
    "Assalamualaikum",
    "Tetap Semangat",
    "Hola",
    "Bonjoure", 
  ];

  @override
  Widget build(BuildContext context) {
    // Random pilih salah satu greetings
    final random = Random();
    final String randomGreeting = greetings[random.nextInt(greetings.length)];
    final width = MediaQuery.of(context).size.width;
    final topInset = MediaQuery.of(context).padding.top; // status bar

    return Scaffold(
      body: Stack(
        children: [
          // === Background gambar, stack paling bawah ===
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/background.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // === Konten scrollable (di bawah profile bar) ===
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                24,
                // ruang untuk sticky bar + sedikit jarak
                (topInset + 65 + 24),
                24,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section 1
                  Container(
                    width: width,
                    height: 210,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Anda Memiliki beberapa tugas hari ini!",
                            style: sectionTitleStyle,
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 100,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                buildActivityCard(
                                  title: "Tugas 1",
                                  imagepath: "assets/images/bg1.png",
                                ),
                                const SizedBox(width: 8),
                                buildActivityCard(
                                  title: "Tugas 2",
                                  imagepath: "assets/images/bg2.png",
                                ),
                                const SizedBox(width: 8),
                                buildActivityCard(
                                  title: "Tugas 3",
                                  imagepath: "assets/images/bg3.png",
                                ),
                                const SizedBox(width: 8),
                                buildActivityCard(
                                  title: "Tugas 4",
                                  imagepath: "assets/images/bg3.png",
                                ),
                                const SizedBox(width: 8),
                                buildActivityCard(
                                  title: "Tugas 5",
                                  imagepath: "assets/images/bg3.png",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  Container(
                    width: width,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: width,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: width,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // === Profile Bar ===
          Positioned(
            top: topInset + 16, // di bawah status bar
            left: 24,
            right: 24,
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color:const Color.fromARGB(255, 32, 68, 72),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    // Avatar
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/profile.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),

                    // Greeting
                    Expanded(
                      child: Text(
                        "$randomGreeting $textUsername",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color.fromARGB(255, 39, 41, 52),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),

                    // Contoh aksi kanan (opsional)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildActivityCard({required String title, required String imagepath}) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 140,
        height: 100,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagepath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    ),
  );
}
