// add habit page
import 'dart:async';
import 'package:ubittracker/main.dart';
import 'app_theme.dart';

import 'package:flutter/material.dart';

class AddHabitPage extends StatefulWidget {
  const AddHabitPage({super.key});


  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final String _defaultImagePath = "assets/images/default.png";
  TimeOfDay? _selectedTime;
  bool _isLoading = false;



  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(context: context, initialTime: _selectedTime ??TimeOfDay.now() );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _saveHabit() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Judul habit tidak boleh kosong."),
        backgroundColor: AppTheme.destrctiveColor,
      ));
      return;
    }

    if(_selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Harap pilih waktu pelaksanaan."),
        backgroundColor: AppTheme.destrctiveColor,
      ));
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final userId = supabase.auth.currentUser!.id;
      final executionTimeString = '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}:00';

      final habitData = {
        'user_id': userId,
        'title': title,
        'description': description.isEmpty ? null : description,
        'streak': 0,
        'execution_time': executionTimeString,
      };

      await supabase.from('habits').insert(habitData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Habit berhasil ditambahkan!."),
        backgroundColor: AppTheme.successColor,

      ));
      Navigator.pop(context, true);
      }
    }catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Gagal Menyimpan habit: ${e.toString()}."),
        backgroundColor: AppTheme.destrctiveColor,
      ));
      }
    }finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }



  }

  // void _saveHabit() {
  //   // memastikan judul tidak kosong
  //   if (_titleController.text.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Judul habit tidak boleh ")));
  //     return;
  //   }

  //   if (_selectedTime == null){
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Harap Pilih waktu pelaksanaan"))
  //     );
  //     return;
  //   }

  //   final newHabit = Habit(
  //       title: _titleController.text,
  //       description: _descriptionController.text,
  //       imagepath: _defaultImagePath,
  //       streak: 0,
  //       executionTime: _selectedTime!
  //       );


  //   Navigator.pop(context, newHabit);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah habit baru"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                  labelText: "Judul Habit",
                  hintText: "Contoh: baca buku",
                  border: OutlineInputBorder()),
            ),
            const SizedBox(
              height: 16,
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                  labelText: "Deskiprsi (optional)",
                  hintText: "Contoh: baca minimal 15",
                  border: OutlineInputBorder()),
              maxLines: 3,
            ),
            const SizedBox(
              height: 24,
            ),
            ListTile(
              leading:  const Icon(Icons.access_time_outlined),
              title: Text(
                _selectedTime == null
                  ? "Pilih waktu Pelaksanaan"
                  : 'Waktu ${_selectedTime!.format(context)}',
              ),
              onTap: _selectTime,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Theme.of(context).disabledColor)
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveHabit,
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16)),
              child: _isLoading
              ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2,),
              ) : const Text("Simpan habit", style: TextStyle(),)
            )
          ],
        ),
      ),
    );
  }
}
