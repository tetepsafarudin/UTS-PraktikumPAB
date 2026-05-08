import 'package:flutter/material.dart';

class UserInputScreen extends StatefulWidget {
  const UserInputScreen({super.key});

  @override
  State<UserInputScreen> createState() => _UserInputScreenState();
}

class _UserInputScreenState extends State<UserInputScreen> {
  final _nameCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  String _result = '';

  void _submit() {
    setState(() {
      _result =
          'Halo, ${_nameCtrl.text.isEmpty ? 'Anonim' : _nameCtrl.text}!\n"${_msgCtrl.text}"';
    });
  }

  InputDecoration _inputDeco(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF8B7328)),
      prefixIcon: Icon(icon, color: const Color(0xFF8B7328)),
      filled: true,
      fillColor: const Color(0xFF6B000B),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFD4AF37)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Input Example')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              style: const TextStyle(color: Color(0xFFF0D060)),
              decoration: _inputDeco('Nama', Icons.person),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _msgCtrl,
              style: const TextStyle(color: Color(0xFFF0D060)),
              maxLines: 3,
              decoration: _inputDeco('Pesan', Icons.message),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: const Color(0xFF350000),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Kirim',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ),
            if (_result.isNotEmpty) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF6B000B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  _result,
                  style: const TextStyle(
                      color: Color(0xFFF0D060), fontSize: 15, height: 1.5),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}