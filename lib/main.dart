import 'package:flutter/material.dart';
import 'package:responsi_123230128/screen/login_page.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_123230128/models/library_game.dart';

void main() async {
  // Memastikan perangkat siap sebelum menjalankan aplikasi
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // Menginisialisasi Hive
  await Hive.initFlutter();
  
  // Mendaftarkan Adapter yang baru saja kita buat
  Hive.registerAdapter(LibraryGameAdapter()); 
  
  // Membuka kotak (tabel database) bernama 'libraries'
  await Hive.openBox<LibraryGame>('libraries'); 

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
