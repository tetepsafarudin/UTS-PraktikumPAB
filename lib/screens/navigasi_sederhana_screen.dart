import 'package:flutter/material.dart';
import 'counter_screen.dart';
import 'widget_bertingkat_screen.dart';
import 'user_input_screen.dart';
import 'dynamic_list_screen.dart';
import 'grid_view_screen.dart';
import 'tentang_saya_screen.dart';

class NavigasiSederhanaScreen extends StatelessWidget {
  const NavigasiSederhanaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigasi Sederhana')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.map_outlined,
                size: 64,
                color: Color(0xFFD4AF37),
              ),
              const SizedBox(height: 20),
              const Text(
                'Pilih Halaman',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tekan salah satu tombol untuk berpindah halaman.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF8B7328), fontSize: 14),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView(
                  children: [
                    _navButton(context, 'Counter', const CounterScreen()),
                    _navButton(
                      context,
                      'Widget Bertingkat',
                      const WidgetBertingkatScreen(),
                    ),
                    _navButton(
                      context,
                      'User Input Example',
                      const UserInputScreen(),
                    ),
                    _navButton(
                      context,
                      'Dynamic List Example',
                      const DynamicListScreen(),
                    ),
                    _navButton(context, 'Grid View', const GridViewScreen()),
                    _navButton(
                      context,
                      'Tentang Saya',
                      const TentangSayaScreen(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navButton(BuildContext context, String label, Widget destination) {
    final Map<String, IconData> iconMap = {
      'Counter': Icons.calculate,
      'Widget Bertingkat': Icons.layers,
      'User Input Example': Icons.input,
      'Dynamic List Example': Icons.list,
      'Grid View': Icons.grid_3x3,
      'Tentang Saya': Icons.person,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton.icon(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destination),
        ),
        icon: Icon(iconMap[label] ?? Icons.arrow_forward),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD4AF37),
          foregroundColor: const Color(0xFF350000),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}
