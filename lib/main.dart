import 'package:flutter/material.dart';
// Import tetap sama seperti kodingan asli Anda
import 'praktikum2_1_mediaquery.dart';
import 'praktikum2_2_responsive_row_column.dart';
import 'praktikum2_3_layoutbuilder.dart';
import 'praktikum2_4_grid_adaptive.dart';
import 'praktikum2_5_mini_project_responsive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Desain Adaptif & Responsif',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed:
            Colors.indigo, // Menggunakan warna indigo agar lebih modern
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan ExtendBodyBehindAppBar agar gradasi background terlihat sampai atas
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Learning Hub',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.indigo.shade800,
              Colors.indigo.shade400,
              Colors.blue.shade200,
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 8.0, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, Selamat Belajar!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Pilih materi desain responsif di bawah ini:',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            _buildMenuCard(
              context,
              '2.1 - MediaQuery',
              'Deteksi ukuran layar & orientasi',
              Icons.devices_other_rounded,
              [Colors.blue, Colors.lightBlueAccent],
              const Praktikum21MediaQuery(),
            ),
            _buildMenuCard(
              context,
              '2.2 - Responsif Dasar',
              'Layout Flex: Column vs Row',
              Icons.view_quilt_rounded,
              [Colors.green, Colors.lightGreenAccent],
              const Praktikum22Responsive(),
            ),
            _buildMenuCard(
              context,
              '2.3 - LayoutBuilder',
              'Kontrol widget secara lokal',
              Icons.layers_outlined,
              [Colors.orange, Colors.orangeAccent],
              const Praktikum23LayoutBuilder(),
            ),
            _buildMenuCard(
              context,
              '2.4 - Grid Adaptif',
              'Grid sistem otomatis (Auto-fit)',
              Icons.grid_view_rounded,
              [Colors.purple, Colors.purpleAccent],
              const Praktikum24GridAdaptive(),
            ),
            _buildMenuCard(
              context,
              '2.5 - Mini Project',
              'Studi kasus List & Grid kompleks',
              Icons.auto_awesome_mosaic_rounded,
              [Colors.red, Colors.orangeAccent],
              const Praktikum25MiniProject(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    List<Color> colors,
    Widget page,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.white.withOpacity(0.9), // Sedikit transparan
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => page),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: colors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(icon, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.black26,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
