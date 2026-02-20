import 'package:flutter/material.dart';
import 'counter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('กองทัพลัพเมเทโอรอยด์'),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('เดบบี้')));
              },
            ),
          ),
        ],
      ),

      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            UserAccountsDrawerHeader(
              accountName: Text('Hitori'),
              accountEmail: Text('hitori@email.com'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(leading: Icon(Icons.home), title: Text('หน้าแรก')),
            ListTile(leading: Icon(Icons.settings), title: Text('ตั้งค่า')),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'เมม 80 บาท',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            /// ปุ่มเดิม
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('อวยเดบิรุน')));
              },
              child: const Text('อวยเดบิรุน'),
            ),

            const SizedBox(height: 16),

            /// ✅ ปุ่มไปหน้า Counter
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CounterScreen()),
                );
              },
              child: const Text('ไปหน้า Counter'),
            ),
          ],
        ),
      ),
    );
  }
}
