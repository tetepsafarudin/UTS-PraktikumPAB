import 'package:flutter/material.dart';

class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
  final List<Map<String, dynamic>> _items = const [
    {'label': 'Pantai', 'icon': Icons.water},
    {'label': 'Gunung', 'icon': Icons.landscape},
    {'label': 'Budaya', 'icon': Icons.museum},
    {'label': 'Kuliner', 'icon': Icons.restaurant},
    {'label': 'Air Terjun', 'icon': Icons.waves},
    {'label': 'Sejarah', 'icon': Icons.history},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grid View')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
          ),
          itemCount: _items.length,
          itemBuilder: (_, i) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _GridDetailScreen(
                      label: _items[i]['label'] as String,
                      icon: _items[i]['icon'] as IconData,
                    ),
                  ),
                );
              },
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: const Color(0xFF6B000B),
                  shape: BoxShape.circle,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _items[i]['icon'] as IconData,
                      color: const Color(0xFFD4AF37),
                      size: 40,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _items[i]['label'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFF0D060),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GridDetailScreen extends StatelessWidget {
  const _GridDetailScreen({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(label)),
      body: Container(
        color: const Color(0xFFF3C4FF),
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 84, color: const Color(0xFF6B000B)),
            const SizedBox(height: 24),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF350000),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Ini adalah detail halaman $label. Tekan tombol di bawah untuk kembali ke daftar grid.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF8B7328),
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6B000B),
                foregroundColor: const Color(0xFFD4AF37),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
