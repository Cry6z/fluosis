import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  final String adminId;
  final String adminName;
  final String adminEmail;
  final String adminPassword;

  const ProfilPage({
    super.key,
    required this.adminId,
    required this.adminName,
    required this.adminEmail,
    required this.adminPassword,
  });

  String getCensoredPassword(String password) {
    return '•' * password.length; // Display bullets for each password character
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: const Color.fromARGB(255, 56, 94, 104),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('ID', adminId),
                  const SizedBox(height: 10),
                  _buildInfoRow('Name', adminName),
                  const SizedBox(height: 10),
                  _buildInfoRow('Email', adminEmail),
                  const SizedBox(height: 10),
                  _buildInfoRow('Password', getCensoredPassword(adminPassword)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          '$label: ',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ],
    );
  }
}
