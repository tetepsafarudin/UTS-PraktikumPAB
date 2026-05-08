import 'package:flutter/material.dart';

class TentangSayaScreen extends StatelessWidget {
  const TentangSayaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Saya')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFD4AF37),
                      width: 3,
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/profile.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                _infoBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Nama',
                        style: TextStyle(
                          color: Color(0xFF8B7328),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Tetep Safarudin',
                        style: TextStyle(
                          color: Color(0xFFF0D060),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 18),
                      Text(
                        '20241320065',
                        style: TextStyle(
                          color: Color(0xFF8B7328),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        '123456789',
                        style: TextStyle(
                          color: Color(0xFFF0D060),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 18),
                      Text(
                        'Jurusan',
                        style: TextStyle(
                          color: Color(0xFF8B7328),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Sistem Informasi',
                        style: TextStyle(
                          color: Color(0xFFF0D060),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 18),
                      Text(
                        'Universitas',
                        style: TextStyle(
                          color: Color(0xFF8B7328),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Universitas Kebangsaan Republik Indonesia',
                        style: TextStyle(
                          color: Color(0xFFF0D060),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6B000B),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Mahasiswa Sistem Informasi yang memiliki minat besar di bidang teknologi dan pengembangan aplikasi menggunakan Flutter. Aktif mempelajari pembuatan aplikasi mobile modern dengan tampilan responsif dan user-friendly menggunakan bahasa pemrograman Dart. Memiliki ketertarikan pada dunia software development, AI, desain antarmuka, serta pengembangan proyek aplikasi untuk meningkatkan kemampuan di bidang teknologi informasi.',
                    style: TextStyle(
                      color: Color(0xFFF0D060),
                      fontSize: 14,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoBox({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF6B000B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
