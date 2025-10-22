// widget profile bar
import 'package:flutter/material.dart';
import 'dart:math';

class ProfileBar extends StatefulWidget {
  final String username;
  final String email;
  final VoidCallback onLogout;
  final VoidCallback onEditProfil;
  final VoidCallback onSettings;

  const ProfileBar({
    super.key,
    required this.username,
    required this.email,
    required this.onLogout,
    required this.onSettings,
    required this.onEditProfil,
  });

  @override
  State<ProfileBar> createState() => _ProfileBarState();
}

class _ProfileBarState extends State<ProfileBar> {
  bool isProfileExpanded = false;

  late String randomGreeting;

  final List<String> greetings = const [
    "Hai",
    "Selamat Datang",
    "Apa Kabar",
    "Halo",
    "Assalamualaikum",
    "Tetap Semangat",
    "Hola",
    "Bonjoure",
    "Ni hao",
    "Konnichiwa"
  ];
  @override
  void initState() {
    super.initState();
    final random = Random();
    randomGreeting = greetings[random.nextInt(greetings.length)];
  }

  @override
  Widget build(BuildContext context) {
    const minHeight = 48.0 + 16.0;
    const maxheight = 300.0;
    final theme = Theme.of(context);

    // random grettings

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      constraints: const BoxConstraints(maxWidth: 700),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        height: isProfileExpanded ? maxheight : minHeight,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
            ]),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child:
                isProfileExpanded ? buildExpandedView() : buildMinimizedView(),
          ),
        ),
      ),
    );
  }

  Widget buildMinimizedView() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      key: const ValueKey('minimized'),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage("assets/images/profile.png"),
          ),
          const SizedBox(
            width: 16,
          ),
          Expanded(
            child: Text(
              "$randomGreeting ${widget.username}",
              style:
                  TextStyle(fontSize: 16, color: theme.colorScheme.onSurface),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                isProfileExpanded = true;
              });
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.all(8),
              child: Icon(
                Icons.menu,
                color: theme.colorScheme.onSurface,
              ),
            ),
          )
        ],
      ),
    );
  } //minimized

  Widget buildExpandedView() {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            isProfileExpanded = false;
          });
        },
        child: Stack(
          key: const ValueKey('expanded'),
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("assets/images/profile.png"),
                ),
                const SizedBox(
                  height: 12,
                ),
                Text(widget.username,
                    style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold)),
                Text(widget.email,
                    style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.7))),
                const SizedBox(
                  height: 40,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          widget.onEditProfil();
                        },
                        label: const Text("Edit Profile"),
                        icon: const Icon(Icons.edit),
                      ),
                      ElevatedButton.icon(
                        onPressed: widget.onLogout,
                        label: const Text("Log Out"),
                        icon: const Icon(Icons.logout),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                  onPressed: () {
                    widget.onSettings();
                  },
                  icon: Icon(
                    Icons.settings,
                    color: theme.colorScheme.onSurface,
                  )),
            )
          ],
        ),
      ),
    );
  }
}
