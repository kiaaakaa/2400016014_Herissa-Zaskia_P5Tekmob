import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

//////////////////////////////////////////////////////
// HALAMAN PROFILE CARD
//////////////////////////////////////////////////////

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Card"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Container(
            width: 320,
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // FOTO PROFILE
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage(
                    'assets/foto.jpeg',
                  ),
                ),

                const SizedBox(height: 20),

                // NAMA
                const Text(
                  "Herissa Zaskia Larasati",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                // PROGRAM STUDI
                const Text(
                  "Program Studi Sistem Informasi",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 15),

                // STATUS
                const Text(
                  "Flutter Developer Beginner",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // BUTTON NAVIGASI
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const KalkulatorPage(),
                      ),
                    );
                  },

                  child: const Text(
                    "Buka Kalkulator",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// HALAMAN KALKULATOR
//////////////////////////////////////////////////////

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() =>
      _KalkulatorPageState();
}

class _KalkulatorPageState
    extends State<KalkulatorPage> {

  TextEditingController angka1 =
      TextEditingController();

  TextEditingController angka2 =
      TextEditingController();

  double hasil = 0;

  void tambah() {
    setState(() {
      hasil =
          double.parse(angka1.text) +
          double.parse(angka2.text);
    });
  }

  void kurang() {
    setState(() {
      hasil =
          double.parse(angka1.text) -
          double.parse(angka2.text);
    });
  }

  void kali() {
    setState(() {
      hasil =
          double.parse(angka1.text) *
          double.parse(angka2.text);
    });
  }

  void bagi() {
    setState(() {
      hasil =
          double.parse(angka1.text) /
          double.parse(angka2.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kalkulator Sederhana",
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // INPUT ANGKA PERTAMA
            TextField(
              controller: angka1,
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText:
                    "Input Angka Pertama",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // INPUT ANGKA KEDUA
            TextField(
              controller: angka2,
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText:
                    "Input Angka Kedua",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON OPERASI
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: [

                ElevatedButton(
                  onPressed: tambah,
                  child: const Text("+"),
                ),

                ElevatedButton(
                  onPressed: kurang,
                  child: const Text("-"),
                ),

                ElevatedButton(
                  onPressed: kali,
                  child: const Text("×"),
                ),

                ElevatedButton(
                  onPressed: bagi,
                  child: const Text("÷"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // HASIL
            Text(
              "Hasil: $hasil",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}