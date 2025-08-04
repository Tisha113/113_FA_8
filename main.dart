import 'package:flutter/material.dart';

void main() {
  runApp(const MyIDApp());
}

class MyIDApp extends StatelessWidget {
  const MyIDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student ID Card',
      debugShowCheckedModeBanner: false,
      home: const IDCardScreen(),
    );
  }
}

class IDCardScreen extends StatelessWidget {
  const IDCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student ID Card',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://static.vecteezy.com/system/resources/previews/055/631/158/non_2x/young-woman-wearing-id-card-avatar-icon-for-social-media-profile-picture-vector.jpg'), // Add image in assets
                ),
                const SizedBox(height: 16),
                const Text(
                  'Tisha Bala',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Department of Computer Science',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                const Divider(thickness: 1),
                const ListTile(
                  leading: Icon(Icons.perm_identity),
                  title: Text('ID: 0182310012101113'),
                ),
                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text('tisha@example.com'),
                ),
                const ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('+880 1234 567890'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}