// ignore_for_file: file_names

import 'package:flutter/material.dart';

class ScaffoldPage extends StatefulWidget {
  const ScaffoldPage({super.key});

  @override
  State<ScaffoldPage> createState() => _ScaffoldPageState();
}

class _ScaffoldPageState extends State<ScaffoldPage> {
  int _selectedIndex = 0;
  bool _isDarkMode = false;

  List<Widget> get _pages => <Widget>[
    HomePage(isDarkMode: _isDarkMode),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _isDarkMode
        ? const Color(0xFF121212)
        : Colors.grey.shade100;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('UAS PPB1 25'),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFFFF5F6D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6A11CB), Color(0xFFFF5F6D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () {
                _onItemTapped(0);
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              selected: _selectedIndex == 1,
              onTap: () {
                _onItemTapped(1);
                Navigator.pop(context);
              },
            ),

            const Divider(),

            SwitchListTile(
              secondary: const Icon(Icons.dark_mode),
              title: const Text('Mode Gelap'),
              value: _isDarkMode,
              onChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}

/* ================== HOME ================== */

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  const HomePage({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    final iconColor = isDarkMode ? Colors.white : const Color(0xFF6A11CB);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        color: cardColor,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= SAMBUTAN =================
              Text(
                'Selamat Datang 👋',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Perkenalkan, saya Dwi Savitri Novalia\n'
                'NIM: 3042024061\n'
                'Kelas: 3B\n\n'
                'Aplikasi ini dibuat untuk memenuhi tugas '
                'Ujian Akhir Semester mata kuliah '
                'Pemrograman Perangkat Bergerak (PPB1).',
                style: TextStyle(color: textColor),
              ),

              const SizedBox(height: 20),
              const Divider(),

              // ================= PENGERTIAN DRAWER =================
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.menu, color: iconColor),
                  const SizedBox(width: 8),
                  Text(
                    'Apa itu Drawer?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Drawer adalah panel navigasi yang muncul dari sisi kiri layar '
                'dan digunakan untuk berpindah antar halaman dalam aplikasi Flutter.',
                style: TextStyle(color: textColor),
              ),

              const SizedBox(height: 16),
              Text(
                'Fungsi Drawer:',
                style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
              ),
              const SizedBox(height: 8),
              Text(
                '• Menyediakan navigasi utama aplikasi\n'
                '• Menghemat ruang pada layar\n'
                '• Membuat tampilan aplikasi lebih rapi dan terstruktur',
                style: TextStyle(color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================== PROFILE ================== */

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = isDarkMode ? Colors.grey[300] : Colors.grey[700];
    final cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // JUDUL
          Text(
            'Profil Mahasiswa',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 16),

          // CARD MEMANJANG
          Card(
            color: cardColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // ===== BAGIAN ATAS (FOTO + DATA) =====
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'assets/profilee.jpg',
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dwi Savitri Novalia',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'NIM : 3042024061',
                              style: TextStyle(color: subTextColor),
                            ),
                            Text(
                              'Kelas : 3B',
                              style: TextStyle(color: subTextColor),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  Divider(color: subTextColor),
                  const SizedBox(height: 16),

                  // ===== BAGIAN BAWAH (FOOTER AKADEMIK) =====
                  Text(
                    'JURUSAN TEKNIK ELEKTRO DAN TEKNIK INFORMATIKA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'PROGRAM STUDI D-3 TEKNOLOGI INFORMASI',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: subTextColor),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'POLITEKNIK NEGERI KETAPANG 2025',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: subTextColor),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
