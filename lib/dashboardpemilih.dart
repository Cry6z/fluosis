import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DashboardPemilihPage extends StatefulWidget {
  const DashboardPemilihPage({super.key});

  @override
  _DashboardPemilihPageState createState() => _DashboardPemilihPageState();
}

class _DashboardPemilihPageState extends State<DashboardPemilihPage> {
  String? _kandidatTerpilih;
  String? _nisnPemilih;
  List<dynamic> _candidates = [];
  bool _isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?; 
    _nisnPemilih = args?['nisn'];
  }

  @override
  void initState() {
    super.initState();
    _fetchCandidates();
  }

  Future<void> _fetchCandidates() async {
    try {
      final response = await http.get(Uri.parse('http://localhost/flutter-login-signup/get_candidates.php'));
      if (response.statusCode == 200) {
        setState(() {
          _candidates = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        _showErrorSnackbar('Failed to load candidates');
      }
    } catch (e) {
      _showErrorSnackbar('Error: $e');
    }
  }

Future<void> _submitVote(String nisn, String nomorKandidat) async {
  try {
    final response = await http.post(
      Uri.parse('http://localhost/flutter-login-signup/update_voting.php'),
      body: {
        'nisn': nisn,
        'calon_dipilih': nomorKandidat,
      },
    );

    if (response.statusCode == 200) {
      var responseBody = json.decode(response.body);
      
      // Debugging: Print the response body to check its contents
      print('Response body: $responseBody');

      // Check if 'status' exists and is 'success'
      if (responseBody['status'] == 'success') {
        _showSuccessSnackbar('Voting berhasil dikirim!');
      } else {
        _showErrorSnackbar('Gagal mengirim suara: ${responseBody['message'] ?? 'Unknown error'}');
      }
    } else {
      _showErrorSnackbar('Gagal mengirim suara, server tidak merespons.');
    }
  } catch (e) {
    _showErrorSnackbar('Terjadi kesalahan: $e');
  }
}


  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pemilih'),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 56, 104, 67)),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pushNamed(context, '/'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => Navigator.pushReplacementNamed(context, '/login'),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: _candidates.length,
                      itemBuilder: (context, index) {
                        final candidate = _candidates[index];
                        return CandidateCard(
                          candidateNumber: candidate['nomor'].toString(),
                          candidateImage: candidate['image'],
                          candidateNis: candidate['nis'].toString(),
                          candidateName: candidate['nama'],
                          candidateClass: candidate['kelas'],
                          isSelected: _kandidatTerpilih == candidate['nomor'].toString(),
                          onTap: () => _pilihKandidat(candidate['nomor'].toString()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: const Color.fromARGB(255, 50, 54, 58),
                      elevation: 6,
                    ),
                    onPressed: _kandidatTerpilih == null ? null : _konfirmasiSuara,
                    child: const Text(
                      'Kirim Suara',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  void _pilihKandidat(String nomorKandidat) {
    setState(() {
      _kandidatTerpilih = nomorKandidat;
    });
  }

  void _konfirmasiSuara() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi'),
          content: Text('Anda telah memilih kandidat No. $_kandidatTerpilih. Apakah Anda yakin?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (_nisnPemilih != null && _kandidatTerpilih != null) {
                  _submitVote(_nisnPemilih!, _kandidatTerpilih!);
                }
              },
              child: const Text('Ya'),
            ),
          ],
        );
      },
    );
  }
}

class CandidateCard extends StatelessWidget {
  final String candidateNumber;
  final String candidateImage;
  final String candidateNis;
  final String candidateName;
  final String candidateClass;
  final bool isSelected;
  final VoidCallback onTap;

  const CandidateCard({
    super.key,
    required this.candidateNumber,
    required this.candidateImage,
    required this.candidateNis,
    required this.candidateName,
    required this.candidateClass,
    required this.onTap,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: isSelected ? const Color.fromARGB(255, 182, 211, 252) : Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(candidateImage, height: 150, width: 150, fit: BoxFit.cover),
            ),
            const SizedBox(height: 10),
            Text('No. $candidateNumber', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('NIS: $candidateNis'),
            Text(candidateName),
            Text(candidateClass),
          ],
        ),
      ),
    );
  }
}
