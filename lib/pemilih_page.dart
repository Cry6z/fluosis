import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PemilihPage extends StatefulWidget {
  const PemilihPage({super.key});

  @override
  _PemilihPageState createState() => _PemilihPageState();
}

class _PemilihPageState extends State<PemilihPage> {
  List<Map<String, dynamic>> _pemilihList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPemilihData();
  }

  // Fetch data from the server
  Future<void> fetchPemilihData() async {
    try {
      var url = Uri.parse('http://localhost/flutter-login-signup/fetch_pemilih.php');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          _pemilihList = List<Map<String, dynamic>>.from(json.decode(response.body));
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print('Error fetching data: $e');
    }
  }

  // Add new pemilih to the server
  Future<void> addPemilih(String nisn, String nama, String kelas, String jurusan, String calonDipilih) async {
    var url = Uri.parse('http://localhost/flutter-login-signup/register.php');
    var response = await http.post(url, body: {
      "nisn": nisn,
      "nama_pemilih": nama,
      "kelas": kelas,
      "jurusan": jurusan,
    });

    if (response.statusCode == 200) {
      var responseBody = json.decode(response.body);
      if (responseBody["status"] == "success") {
        fetchPemilihData(); // Reload data after adding
      } else {
        print('Failed to add pemilih');
      }
    } else {
      print('Failed to add pemilih');
    }
  }

  // Update pemilih data on the server
  Future<void> updatePemilih(String nisn, String nama, String kelas, String jurusan, String calonDipilih) async {
    var url = Uri.parse('http://localhost/flutter-login-signup/update_pemilih.php');
    var response = await http.post(url, body: {
      "nisn": nisn,
      "nama_pemilih": nama,
      "kelas": kelas,
      "jurusan": jurusan,
      "calon_dipilih": calonDipilih,
    });

    if (response.statusCode == 200) {
      var responseBody = json.decode(response.body);
      if (responseBody["status"] == "success") {
        fetchPemilihData(); // Reload data after update
      } else {
        print('Update failed');
      }
    } else {
      print('Failed to update pemilih');
    }
  }

  // Delete pemilih data from the server
  Future<void> deletePemilih(String nisn) async {
    var url = Uri.parse('http://localhost/flutter-login-signup/delete_pemilih.php');
    var response = await http.post(url, body: {"nisn": nisn});
    if (response.statusCode == 200) {
      setState(() {
        _pemilihList.removeWhere((pemilih) => pemilih['nisn'] == nisn);
      });
    } else {
      print('Failed to delete pemilih');
    }
  }

  // Dialog to add new pemilih
  void _showAddDialog() {
    final TextEditingController nisnController = TextEditingController();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController kelasController = TextEditingController();
    final TextEditingController jurusanController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Add New Pemilih"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nisnController,
                decoration: const InputDecoration(labelText: 'NISN'),
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nama'),
              ),
              TextField(
                controller: kelasController,
                decoration: const InputDecoration(labelText: 'Kelas'),
              ),
              TextField(
                controller: jurusanController,
                decoration: const InputDecoration(labelText: 'Jurusan'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                addPemilih(
                  nisnController.text,
                  nameController.text,
                  kelasController.text,
                  jurusanController.text,
                  ''
                );
                Navigator.pop(ctx);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  // Dialog to edit pemilih data
  void _showEditDialog(Map<String, dynamic> pemilih) {
    final TextEditingController nisnController = TextEditingController(text: pemilih['nisn']);
    final TextEditingController nameController = TextEditingController(text: pemilih['nama_pemilih']);
    final TextEditingController kelasController = TextEditingController(text: pemilih['kelas']);
    final TextEditingController jurusanController = TextEditingController(text: pemilih['jurusan']);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Edit Pemilih"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nisnController,
                decoration: const InputDecoration(labelText: 'NISN'),
                enabled: false, // Disable NISN editing for primary key constraint
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nama'),
              ),
              TextField(
                controller: kelasController,
                decoration: const InputDecoration(labelText: 'Kelas'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                updatePemilih(
                  nisnController.text,
                  nameController.text,
                  kelasController.text,
                  jurusanController.text,
                  '',
                );
                Navigator.pop(ctx);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar User Pemilih'),
        backgroundColor: const Color.fromARGB(255, 56, 86, 104),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _pemilihList.length,
              itemBuilder: (context, index) {
                final pemilih = _pemilihList[index];
                return Card(
                  child: ListTile(
                    title: Text('${pemilih['nama_pemilih']} (NISN: ${pemilih['nisn']})'),
                    subtitle: Text('Kelas: ${pemilih['kelas']}, Jurusan: ${pemilih['jurusan']}\nCalon Dipilih: ${pemilih['calon_dipilih']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showEditDialog(pemilih),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            deletePemilih(pemilih['nisn']);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        backgroundColor: const Color.fromARGB(255, 56, 104, 67),
        child: const Icon(Icons.add),
      ),
    );
  }
}
