import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class HasilVotingPage extends StatefulWidget {
  const HasilVotingPage({super.key});

  @override
  _HasilVotingPageState createState() => _HasilVotingPageState();
}

class _HasilVotingPageState extends State<HasilVotingPage> {
  bool _isLoading = true;
  List<dynamic> _votingResults = [];

  @override
  void initState() {
    super.initState();
    _fetchVotingResults();
  }

  Future<void> _fetchVotingResults() async {
    try {
      final response = await http.get(Uri.parse('http://localhost/flutter-login-signup/get_voting_results.php'));

      if (response.statusCode == 200) {
        setState(() {
          _votingResults = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        _showErrorSnackbar('Failed to load voting results');
      }
    } catch (e) {
      _showErrorSnackbar('Error: $e');
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Voting'),
        backgroundColor: const Color.fromARGB(255, 56, 104, 67),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: _votingResults.length,
                itemBuilder: (context, index) {
                  final result = _votingResults[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('Calon: ${result['nama']}'),
                      subtitle: Text('Jumlah Suara: ${result['votes']}'),
                      leading: Image.network(result['image'], height: 50, width: 50, fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
