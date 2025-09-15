// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Expanded',
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text("Expanded"),
//         ),
//         body: Column(
//           children: [
//             _kotakUji(Colors.amber, 150, 'Normal'),
//             Flexible(
//               fit: FlexFit.loose,
//               flex: 1,
//               child: _kotakUji(Colors.green, 100, 'Flexible'),
//             ),
//             Expanded(
//               flex: 2,
//               child: _kotakUji(Colors.blue, 250, 'Expanded'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Container _kotakUji(Color warna, double tinggi, String teks) {
//     return Container(
//       width: double.infinity,
//       height: tinggi,
//       color: warna,
//       alignment: const Alignment(0.0, 0.0),
//       child: Text(
//         teks,
//         style: const TextStyle(fontSize: 30, color: Colors.white),
//       ),
//     );
//   }
// }

//TUGAS
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Control Bar Pemutar Musik',
      theme: ThemeData.dark(), // a. Gunakan theme gelap
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pemutar Musik"),
        ),
        body: const Center(
          child: Text(
            "Pemutar Musik",
            style: TextStyle(fontSize: 24),
          ),
        ),
        // b. Letakkan Control Bar di bawah layar
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10), // c. padding
          color: Colors.black54, // latar belakang Control Bar
          child: Row(
            children: [
              // d. Isi Control Bar
              Expanded(
                child: Icon(Icons.shuffle, color: Colors.white),
              ),
              Expanded(
                child: Icon(Icons.skip_previous, color: Colors.white),
              ),
              // f. Tombol Play lebih besar
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: Icon(Icons.play_circle_fill, color: Colors.white, size: 48),
              ),
              Expanded(
                child: Icon(Icons.skip_next, color: Colors.white),
              ),
              Expanded(
                child: Icon(Icons.repeat, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
