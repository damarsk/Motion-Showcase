import 'package:material_ui/material_ui.dart';

import 'button.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF6B93B5),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Yang gatau text keren',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.account_balance, color: Colors.white),
                      const SizedBox(width: 12),
                      Image.asset(
                        'assets/foto1.jpg',
                        width: 60,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nama Saya Fiqri',
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              'Suka makan nasi',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('PRESS ME'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Image.asset(
                  'assets/foto2.jpeg',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 24),
                ButtonCustom(
                  text: 'Tolong aku',
                  subText: 'Hello World',
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                ButtonCustom(text: 'Save me', onTap: () {}),
                const SizedBox(height: 12),
                ButtonCustom(text: 'Press Me', onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
