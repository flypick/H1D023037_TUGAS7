import 'package:flutter/material.dart';
import 'package:h1d023037_tugas_7/sidemenu.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? namauser;

  void _loadUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
     namauser = prefs.getString('username'); 
  });
}

@override
  void initState() {
    super.initState();
    _loadUsername();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      drawer: const Sidemenu(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sentiment_satisfied_alt, size: 100, color: Colors.teal),
            const SizedBox(height: 20),
            const Text("Selamat Datang!", style: TextStyle(fontSize: 18, color: Colors.grey)),

            Text(
              namauser ?? "Tamu",
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}