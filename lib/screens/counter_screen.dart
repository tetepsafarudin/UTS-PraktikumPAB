import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Nilai Counter:',
              style: TextStyle(color: Color(0xFF8B7328), fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text(
              '$_count',
              style: const TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 72,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(Icons.remove, () => setState(() => _count--)),
                const SizedBox(width: 24),
                _buildButton(Icons.refresh, () => setState(() => _count = 0)),
                const SizedBox(width: 24),
                _buildButton(Icons.add, () => setState(() => _count++)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(IconData icon, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6B000B),
        foregroundColor: const Color(0xFFD4AF37),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.all(16),
        elevation: 0,
      ),
      child: Icon(icon, size: 22),
    );
  }
}