import 'package:flutter/material.dart';
import 'counter_screen.dart';
import 'widget_bertingkat_screen.dart';
import 'user_input_screen.dart';
import 'dynamic_list_screen.dart';
import 'navigasi_sederhana_screen.dart';
import 'grid_view_screen.dart';
import 'tentang_saya_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<bool> _clicked = List.filled(7, false);

  final List<String> _labels = [
    'Counter',
    'Widget Bertingkat',
    'User Input Example',
    'Dynamic List Example',
    'Navigasi Sederhana',
    'Grid View',
    'Tentang Saya',
  ];

  final List<IconData> _icons = [
    Icons.calculate,
    Icons.layers,
    Icons.input,
    Icons.list,
    Icons.map,
    Icons.grid_3x3,
    Icons.person,
  ];

  final List<Widget> _destinations = [
    const CounterScreen(),
    const WidgetBertingkatScreen(),
    const UserInputScreen(),
    const DynamicListScreen(),
    const NavigasiSederhanaScreen(),
    const GridViewScreen(),
    const TentangSayaScreen(),
  ];

  void _navigate(int index) {
    setState(() => _clicked[index] = true);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => _destinations[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyPorto'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // Welcome Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6B000B), Color(0xFF350000)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'Selamat Datang di MyPorto',
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Portfolio Aplikasi Flutter',
                    style: TextStyle(color: Color(0xFFF0D060), fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Profile Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF6B000B),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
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
                  const SizedBox(width: 20),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tetep Safarudin',
                          style: TextStyle(
                            color: Color(0xFFF0D060),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '20241320065',
                          style: TextStyle(
                            color: Color(0xFFF0D060),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Sistem Informasi',
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Universitas Kebangsaan Republik Indonesia',
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Cek hasil karyaku disini:',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Menu List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _labels.length,
              itemBuilder: (context, index) {
                final isClicked = _clicked[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withValues(alpha: 0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () => _navigate(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isClicked
                          ? const Color(0xFFD4AF37)
                          : const Color(0xFFC0C0C0),
                      foregroundColor: isClicked
                          ? const Color(0xFF350000)
                          : const Color(0xFF333333),
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _icons[index],
                          size: 32,
                          color: isClicked
                              ? const Color(0xFF350000)
                              : const Color(0xFF333333),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            _labels[index],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isClicked
                                  ? const Color(0xFF350000)
                                  : const Color(0xFF333333),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: isClicked
                              ? const Color(0xFF350000)
                              : const Color(0xFF333333),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
