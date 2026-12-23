// Flutter 3.50+ menandai material.dart sebagai deprecated; tugas ini tanpa
// package tambahan, jadi peringatan tersebut diabaikan di file ini.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';

void main() {
  runApp(const AplikasiAkademik());
}

class AplikasiAkademik extends StatelessWidget {
  const AplikasiAkademik({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const DashboardScreen(),
    );
  }
}
