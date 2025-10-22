// habit detail page

import 'package:flutter/material.dart';
import 'package:ubittracker/main_layout.dart';
import 'utils/helpers.dart';
import 'habit_page.dart';
import 'app_theme.dart';

class HabitDetailPage extends StatefulWidget {
  final Habit habit;
  final HabitCallBack onhabitToggled;

  const HabitDetailPage({
    super.key,
    required this.habit,
    required this.onhabitToggled,
  });

  @override
  State<HabitDetailPage> createState() => _HabitDetailPageState();
}

class _HabitDetailPageState extends State<HabitDetailPage> {
  late Habit _currentHabit;
  bool isToggling = false;

  @override
  void initState() {
    super.initState();
    _currentHabit = widget.habit;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final habit = widget.habit;
    // final onhabitToggled = widget.onhabitToggled;
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentHabit.title),
        elevation: 0,
      ),
      // extendBodyBehindAppBar: true, //-- ini berguna untuk agar body nya mdi mulai dari atas banget, jadi bukan di bawah appbar
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              getImageUrlForHabit(_currentHabit.title),
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey,
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 50,
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentHabit.title,
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    _currentHabit.description,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        color: AppTheme.streakColor,
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text("Streak kamu sekarang udah ${_currentHabit.streak}",
                          style: theme.textTheme.bodyMedium),
                      const Spacer(),
                      Column(
                        children: [
                          Checkbox(
                              value: _currentHabit.isCompleteToday,
                              onChanged: _currentHabit.isCompleteToday
                                  ? null
                                  : (bool? value) async {
                                      if (value == true) {
                                        setState(() {
                                          isToggling = true;
                                        });
                                        try {
                                          final Habit? updateHabitFromMain =
                                              await widget.onhabitToggled(
                                                  _currentHabit);

                                          if (updateHabitFromMain != null &&
                                              mounted) {
                                            setState(() {
                                              _currentHabit =
                                                  updateHabitFromMain;
                                            });
                                          } else if (mounted) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(const SnackBar(
                                              content: Text(
                                                  "Gagal menyinkronkan data"),
                                              backgroundColor:
                                                  AppTheme.destrctiveColor,
                                            ));
                                          }
                                        } catch (e) {
                                          if (mounted) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                              content: Text(
                                                  "Gagal update dari detail: ${e.toString()}"),
                                              backgroundColor:
                                                  AppTheme.destrctiveColor,
                                            ));
                                          }
                                        } finally {
                                          if (mounted) {
                                            setState(() {
                                              isToggling = false;
                                            });
                                          }
                                        }
                                      }
                                    })
                        ],
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
