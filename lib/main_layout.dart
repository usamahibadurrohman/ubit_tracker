// main layout
// import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:ubittracker/app_theme.dart';
import 'auth_screen_page.dart';
import 'main.dart';
import 'achievement_page.dart';
import 'dashboard_page.dart';
import 'habit_page.dart';
import 'profile_page.dart';
import 'profile_bar.dart';
// import 'add_habit.dart';
import 'setting_myapp.dart';
import 'dynamic_background.dart';

enum SortType { byTime, byNameAZ, byNameZA }

typedef HabitCallBack = Future<Habit?> Function(Habit);

class MainLayout extends StatefulWidget {
  final String textUsername;
  final String textEmail;
  final Function(ThemeMode) changeTheme;

  const MainLayout(
      {super.key,
      required this.textUsername,
      required this.textEmail,
      required this.changeTheme});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  SortType _currentSortType = SortType.byTime;

  List<Habit> _userHabits = [];
  bool _isLoadingHabits = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _fetchHabits();
      }
    });
  }

  Future<void> _fetchHabits() async {
    // Tampilkan loading di awal
    if (mounted) {
      setState(() {
        _isLoadingHabits = true;
      });
    }

    try {
      final userId = supabase.auth.currentUser!.id;
      final data = await supabase.from('habits').select().eq('user_id', userId);

      if (mounted) {
        _userHabits = data.map((item) {
          final timeParts = (item['execution_time'] as String).split(':');
          final time = TimeOfDay(
              hour: int.parse(timeParts[0]), minute: int.parse(timeParts[1]));

          // Logika untuk isCompleteToday (akan kita sempurnakan nanti)
          bool isCompleted = false;
          if (item['last_completed_date'] != null) {
            final lastCompleted =
                DateTime.parse(item['last_completed_date'] as String);
            final today = DateTime.now();
            isCompleted = lastCompleted.year == today.year &&
                lastCompleted.month == today.month &&
                lastCompleted.day == today.day;
          }

          return Habit(
            id: item['id'] as int,
            // Tambahkan 'id' agar bisa update/delete nanti
            // id: item['id'] as int, // Kita belum punya 'id' di class Habit, tambahkan jika perlu
            title: item['title'] as String,
            description: item['description'] as String? ?? '',
            streak: item['streak'] as int,
            executionTime: time,
            isCompleteToday: isCompleted,
            imagepath: '', // Kita belum menyimpan imagepath di DB, beri default
          );
        }).toList();

        setState(() {
          _isLoadingHabits = false; // Sembunyikan loading
          _sortHabits(_currentSortType); // Urutkan data
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal memuat data habit: ${e.toString()}"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
        setState(() {
          _isLoadingHabits = false; // Sembunyikan loading meski error
        });
      }
    }
  }

  void _addhabit(Habit newHabit) {
    // TODO: Implementasi INSERT ke Supabase di sini
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text("Fitur tambah belum terhubung ke database."),
    ));
    // setState(() {
    //   _userHabits.add(newHabit); // Ini hanya menambah ke list lokal sementara
    //   _sortHabits(_currentSortType);
    // });
  }

  // --- KOMENTAR: Fungsi deleteHabit perlu diubah total nanti untuk DELETE dari Supabase ---
  Future<void> deleteHabit(Habit habitToDelete) async {
    try {
      await supabase.from('habits').delete().eq('id', habitToDelete.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Habit '${habitToDelete.title}' berhasil dihapus"),
          backgroundColor: Colors.grey[700],
        ));

        _fetchHabits();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal menghapus habit: ${e.toString()}"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    }
  }

  void _sortHabits(SortType sortType) {
    double timeToDouble(TimeOfDay time) => time.hour + time.minute / 60.0;

    setState(() {
      _currentSortType = sortType;
      switch (sortType) {
        case SortType.byTime:
          _userHabits.sort((a, b) => timeToDouble(a.executionTime)
              .compareTo(timeToDouble(b.executionTime)));
          break;
        case SortType.byNameAZ:
          _userHabits.sort((a, b) => a.title.compareTo(b.title));
          break;
        case SortType.byNameZA:
          _userHabits.sort((a, b) => b.title.compareTo(a.title));
          break;
      }
    });
  }

  Future<Habit?> _toggleHabitClompetion(Habit habit) async {
    if (habit.isCompleteToday) {
      return null;
    }

    Habit? updateHabit;

    try {
      final newStreak = habit.streak + 1;
      final todayDate = DateTime.now();
      final todayDateString =
          "${todayDate.year}-${todayDate.month.toString().padLeft(2, '0')}-${todayDate.day.toString().padLeft(2, '0')}";

      final updateData = {
        'streak': newStreak,
        'last_completed_date': todayDateString
      };

      await supabase.from('habits').update(updateData).eq('id', habit.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Hebat! Streak '${habit.title}' bertambah! 🔥"),
          backgroundColor: AppTheme.successColor,
        ));
        await _fetchHabits();

        updateHabit = _userHabits.firstWhere(
          (fetchedHabits) => fetchedHabits.id == habit.id,
          // orElse: () => null,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal memperbarui habit: ${e.toString()}"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    }
    return updateHabit;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _logout() async {
    final bool? shouldLogout = await showDialog<bool>(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text("Konfirmasi Logout"),
            content: const Text("Apakah Anda yakin ingin keluar?"),
            actions: <Widget>[
              TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop(false);
                  },
                  child: const Text("Batal")),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop(true);
                  },
                  child: const Text("Keluar")),
            ],
          );
        });
    if (shouldLogout == true) {
      try {
        await supabase.auth.signOut();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal logout: ${e.toString()}"),
          backgroundColor: AppTheme.destrctiveColor,
        ));
      }
    }
  }

  void _editProfil() {
    setState(() {
      _selectedIndex = 3;
    });
  }

  void _settings() {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => SettingMyappPage(
              changeTheme: widget.changeTheme,
            )));
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
      DashboardPage(
        habits: _userHabits,
        onhabitToggled: _toggleHabitClompetion,
      ),
      HabitPage(
          habits: _userHabits,
          onHabitAdded: _addhabit,
          onSortChanged: _sortHabits,
          currentSortType: _currentSortType,
          onHabitDeleted: deleteHabit,
          onhabitToggled: _toggleHabitClompetion,
          onHabitAddedAndRefresh: _fetchHabits),
      const AchievementPage(),
      const ProfilePage()
    ];
    final topInset = MediaQuery.of(context).padding.top;
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          const DynamicBackground(),
          _isLoadingHabits
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Padding(
                  padding: const EdgeInsets.fromLTRB(16, 110, 16, 0),
                  child: widgetOptions.elementAt(_selectedIndex),
                ),
          if (!_isLoadingHabits && _selectedIndex != 3)
            Padding(
              padding: EdgeInsets.fromLTRB(24, topInset, 24, 0),
              child: Align(
                alignment: Alignment.topCenter,
                child: ProfileBar(
                  username: widget.textUsername,
                  email: widget.textEmail,
                  onLogout: _logout,
                  onEditProfil: _editProfil,
                  onSettings: _settings,
                ),
              ),
            )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: theme.bottomNavigationBarTheme.backgroundColor,
        selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor,
        unselectedItemColor: theme.bottomNavigationBarTheme.unselectedItemColor,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.rotate_left_outlined), label: "Habit"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Achievement"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Me"),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
