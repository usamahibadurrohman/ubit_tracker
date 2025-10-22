// import 'package:flutter/material.dart';

// class Hal3 extends StatelessWidget {
//   const Hal3({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false, // biar logo debug hilang
//       home: TodoPage(),
//     );
//   }
// }

// class TodoPage extends StatefulWidget {
//   @override
//   State<TodoPage> createState() => _TodoPageState();
// }

// class _TodoPageState extends State<TodoPage> {
//   // List untuk menyimpan todo
//   List<String> todos = [];

//   // Controller untuk input text
//   final TextEditingController _controller = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("To-Do List"), centerTitle: true),
//       body: Column(
//         children: [
//           // Input + tombol tambah
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(),
//                       hintText: "Masukkan tugas baru",
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.add),
//                   onPressed: () {
//                     setState(() {
//                       if (_controller.text.isNotEmpty) {
//                         todos.add(_controller.text);
//                         _controller.clear();
//                       }
//                     });
//                   },
//                 ),
//               ],
//             ),
//           ),

//           // List todo
//           Expanded(
//             child: ListView.builder(
//               itemCount: todos.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(todos[index]),
//                   trailing: IconButton(
//                     icon: Icon(Icons.delete, color: Colors.red),
//                     onPressed: () {
//                       setState(() {
//                         todos.removeAt(index);
//                       });
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
