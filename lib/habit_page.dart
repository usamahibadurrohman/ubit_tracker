  // habit_page.dart --- habit page ---
  import 'package:flutter/material.dart';
  import 'add_habit.dart';
  import 'habit_detail_page.dart';
  import 'main_layout.dart';
  import 'utils/helpers.dart';
  import 'app_theme.dart';

  // ini model data
  class Habit {
    final int id;
    final String title;
    final String description;
    final String imagepath;
    int streak;
    final TimeOfDay executionTime;
    bool isCompleteToday;

    Habit(
        {required this.id,
        required this.title,
        required this.description,
        required this.imagepath,
        required this.streak,
        this.isCompleteToday = false,
        required this.executionTime,
        });
  }

  class HabitPage extends StatefulWidget {
    final List<Habit> habits;
    final Function(Habit) onHabitAdded;
    final Function(SortType) onSortChanged;
    final SortType currentSortType;
    final Function(Habit) onHabitDeleted;
    final HabitCallBack onhabitToggled;
    final Future<void>  Function() onHabitAddedAndRefresh;


    const HabitPage(
        {super.key,
        required this.habits,
        required this.onHabitAdded,
        required this.onSortChanged,
        required this.currentSortType,
        required this.onHabitDeleted,
        required this.onhabitToggled,
        required this.onHabitAddedAndRefresh});

    @override
    State<HabitPage> createState() => _HabitPageState();
  }

  class _HabitPageState extends State<HabitPage> {
    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);

      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Daftar Habit"),
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 0,
          actions: [
            DropdownButton(
              value: widget.currentSortType,
              icon: const Icon(Icons.sort),
              dropdownColor: Theme.of(context).scaffoldBackgroundColor,
              underline: Container(),
              onChanged: (SortType? newValue) {
                if (newValue != null) {
                  widget.onSortChanged(newValue);
                }
              },
              items: const [
                DropdownMenuItem(
                  value: SortType.byTime,
                  child: Text("Urutkan: Waktu"),
                ),
                DropdownMenuItem(
                  value: SortType.byNameAZ,
                  child: Text("Urutkan: A sampai Z"),
                ),
                DropdownMenuItem(
                  value: SortType.byNameZA,
                  child: Text("Urutkan: Z sampai A"),
                )
              ],
            ),
            const SizedBox(
              width: 16,
            ),
          ],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        body: widget.habits.isEmpty
            ? Center(
                child: Text(
                  "Belum ada habit. \nTekan Tombol + untuk memulai",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              )
            : Center(
                child: Container(
                constraints: const BoxConstraints(maxWidth: 750),
                child: ListView.builder(
                    itemCount: widget.habits.length,
                    itemBuilder: (context, index) {
                      return HabitListItem(
                        habit: widget.habits[index],
                        onDelete: widget.onHabitDeleted,
                        onToggle: widget.onhabitToggled,
                      );
                    }),
              )),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.push<bool>(
              context,
              MaterialPageRoute(builder: (context)=> const AddHabitPage())
            );
            if (result == true && mounted) {
              await widget.onHabitAddedAndRefresh();
            }
          },
          child: const Icon(Icons.add),
        ),
      );
    }
  }

  // membuat custom widget cardnya
  class HabitListItem extends StatelessWidget {
    final Habit habit;
    final Function(Habit) onDelete;
    final HabitCallBack onToggle;

    const HabitListItem(
        {super.key,
        required this.habit,
        required this.onDelete,
        required this.onToggle});

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => HabitDetailPage(
                          habit: habit,
                          onhabitToggled: onToggle,
                        )));
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    getImageUrlForHabit(habit.title),
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(
                  width: 16,
                ),
                Expanded(
                  child: Text(
                    habit.title,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    habit.isCompleteToday
                        ? Icons.check_circle
                        : Icons.check_circle_outline,
                  ),
                  color: habit.isCompleteToday
                      ? AppTheme.successColor
                      : theme.disabledColor,
                  onPressed: habit.isCompleteToday
                      ? null
                      : () {
                          onToggle(habit);
                        },
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == "delete") {
                      // tampilkan konfirmasi
                      showDialog(
                          context: context,
                          builder: (BuildContext dialogContext) {
                            return AlertDialog(
                              title: const Text("Konfirmasi hapus"),
                              content: Text(
                                  "Apakah anda yakin ingin habit '${habit.title}"),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(dialogContext),
                                  child: const Text("Batal"),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.destrctiveColor),
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    onDelete(habit);
                                  },
                                  child: const Text("Ya!"),
                                ),
                              ],
                            );
                          });
                    }
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete,
                            color: AppTheme.destrctiveColor,
                          ),
                          SizedBox(
                            width: 8.0,
                          ),
                          Text("Hapus")
                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    }
  }
