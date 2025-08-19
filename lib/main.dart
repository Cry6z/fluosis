import 'package:flutter/material.dart';
import 'main_page.dart';
import 'login_page.dart';
import 'signup_page.dart';
import 'dashboardpemilih.dart';
import 'dashboardadmin.dart';
import 'loginpemilih_page.dart';
import 'pemilih_page.dart';
import 'calon_page.dart';
import 'profil_page.dart';
import 'hasilVoting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OSIS',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false, // Menghapus banner debug
      initialRoute: '/',
      routes: {
        '/': (context) => const MainPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/admin': (context) => const DashboardadminPage(),
        '/dashboardpemilih': (context) => const DashboardPemilihPage(),
        '/loginpemilih': (context) => const LoginpemilihPage(),

        // Rute tambahan untuk halaman Pemilih, Calon, dan Profil
        '/pemilih': (context) => const PemilihPage(),
        '/calon': (context) => const CalonPage(),
        '/hasilVoting': (context) => const HasilVotingPage(),
         '/profil': (context) => const ProfilPage(
              adminId: '',
              adminName: '',
              adminEmail: '',
              adminPassword: '',
            ),
      },
    );
  }
}
