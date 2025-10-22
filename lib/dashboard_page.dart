// dashboard page
import 'package:flutter/material.dart';
import 'package:glossy/glossy.dart';
import 'package:ubittracker/main_layout.dart';
import 'habit_page.dart';
import 'habit_detail_page.dart';
import 'utils/helpers.dart';

class DashboardPage extends StatelessWidget {
  final List<Habit> habits;
  final HabitCallBack onhabitToggled;
  const DashboardPage(
      {super.key, required this.habits, required this.onhabitToggled});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final TextStyle sectionTitleStyle = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color:
          theme.colorScheme.onSurface, // Warna diubah jadi putih agar kontras
    );
    final width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
            child: Container(
          constraints: const BoxConstraints(maxWidth: 750),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlossyContainer(
                height: 210,
                width: width,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Aktivitas hari ini",
                        style: sectionTitleStyle,
                      ),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          itemCount: habits.length,
                          itemBuilder: (context, index) {
                            final habit = habits[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 12.0),
                              child: buildActivityCard(
                                  context: context,
                                  habit: habit,
                                  onhabitToggled: onhabitToggled),
                            );
                          },
                          scrollDirection: Axis.horizontal,
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              GlossyContainer(
                  height: 180,
                  width: width,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Grafik Progres Mingguan",
                      style: sectionTitleStyle,
                    ),
                  )),
              const SizedBox(
                height: 24,
              ),
              GlossyContainer(
                  height: 180,
                  width: width,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "Kutipan Harian",
                      style: sectionTitleStyle,
                    ),
                  )),
            ],
          ),
        )));
  }
}

Widget buildActivityCard(
    {required BuildContext context,
    required Habit habit,
    required HabitCallBack onhabitToggled}) {
  final theme = Theme.of(context);

  return SizedBox(
    width: 140,
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => HabitDetailPage(
                      habit: habit, onhabitToggled: onhabitToggled)));
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                getImageUrlForHabit(habit.title),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.image_not_supported,
                    color: theme.disabledColor,
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.39),
                ),
              ),
              Center(
                child: Text(
                  habit.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}
