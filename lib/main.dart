import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile',
      theme: ThemeData(useMaterial3: true),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int points = 0;

  void addPoint() => setState(() => points++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4F4),
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('My Profile',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildAvatar(),
            const SizedBox(height: 20),
            const Divider(color: Colors.black, thickness: 1.5),
            const SizedBox(height: 10),
            _buildSection('Name', const Text('Chaniru Weerasuriya', style: TextStyle(fontSize: 16))),
            _buildSection(
              'Email',
              Row(
                children: const [
                  Icon(Icons.email, size: 20),
                  SizedBox(width: 8),
                  Text('gcdweerasuriya@student.nsbm.ac.lk', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
            _buildSection(
              'Points',
              Row(
                children: [
                  const Icon(Icons.star, size: 21),
                  const SizedBox(width: 8),
                  Text('$points', style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addPoint,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildAvatar() {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(Icons.person, size: 90, color: Colors.black54),
          ),
          Positioned(
            right: 5,
            bottom: 15,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
              child: const Icon(Icons.check, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }

  // small helper so I'm not repeating the same title + spacing block 3 times
  Widget _buildSection(String title, Widget content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          content,
        ],
      ),
    );
  }
}
