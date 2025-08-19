import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CalonPage extends StatefulWidget {
  const CalonPage({super.key});

  @override
  _CalonPageState createState() => _CalonPageState();
}

class _CalonPageState extends State<CalonPage> {
  List<Map<String, dynamic>> _calonList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchCalonData();
  }

  // Fetch data from the server
  Future<void> fetchCalonData() async {
    try {
      var url = Uri.parse('http://localhost/flutter-login-signup/get_candidates.php');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          _calonList = List<Map<String, dynamic>>.from(json.decode(response.body));
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Error fetching data: $e');
    }
  }

  // Add new calon to the server
  Future<void> addCalon(String nis, String nama, String kelas, String nomor, String gambar) async {
    try {
      var url = Uri.parse('http://localhost/flutter-login-signup/add_calon.php');
      var response = await http.post(url, body: {
        "nis": nis,
        "nama": nama,
        "kelas": kelas,
        "nomor": nomor,
        "gambar": gambar,
      });

      if (response.statusCode == 200) {
        var responseBody = json.decode(response.body);
        if (responseBody["status"] == "success") {
          fetchCalonData(); // Reload data after adding
        } else {
          _showErrorSnackBar('Failed to add calon');
        }
      } else {
        _showErrorSnackBar('Failed to add calon');
      }
    } catch (e) {
      _showErrorSnackBar('Error adding calon: $e');
    }
  }

  // Update calon data on the server
  Future<void> updateCalon(String nis, String nama, String kelas, String nomor, String gambar) async {
    try {
      var url = Uri.parse('http://localhost/flutter-login-signup/update_calon.php');
      var response = await http.post(url, body: {
        "nis": nis,
        "nama": nama,
        "kelas": kelas,
        "nomor": nomor,
        "gambar": gambar,
      });

      if (response.statusCode == 200) {
        var responseBody = json.decode(response.body);
        if (responseBody["status"] == "success") {
          fetchCalonData(); // Reload data after update
        } else {
          _showErrorSnackBar('Update failed');
        }
      } else {
        _showErrorSnackBar('Failed to update calon');
      }
    } catch (e) {
      _showErrorSnackBar('Error updating calon: $e');
    }
  }

  // Delete calon data from the server
  Future<void> deleteCalon(String nis) async {
    try {
      var url = Uri.parse('http://localhost/flutter-login-signup/delete_calon.php');
      var response = await http.post(url, body: {"nis": nis});
      if (response.statusCode == 200) {
        setState(() {
          _calonList.removeWhere((calon) => calon['nis'] == nis);
        });
      } else {
        _showErrorSnackBar('Failed to delete calon');
      }
    } catch (e) {
      _showErrorSnackBar('Error deleting calon: $e');
    }
  }

  // Display a SnackBar for error messages
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Dialog to add new calon with validation
  void _showAddDialog() {
    final TextEditingController nisController = TextEditingController();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController kelasController = TextEditingController();
    final TextEditingController nomorController = TextEditingController();
    final TextEditingController gambarController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Add New Calon"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField('NIS', nisController),
                _buildTextField('Nama', nameController),
                _buildTextField('Kelas', kelasController),
                _buildTextField('Nomor', nomorController),
                _buildTextField('Gambar URL', gambarController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (_validateFields([nisController, nameController, kelasController, nomorController, gambarController])) {
                  addCalon(
                    nisController.text,
                    nameController.text,
                    kelasController.text,
                    nomorController.text,
                    gambarController.text,
                  );
                  Navigator.pop(ctx);
                } else {
                  _showErrorSnackBar('All fields are required');
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  // Dialog to edit calon data with validation
  void _showEditDialog(Map<String, dynamic> calon) {
    final TextEditingController nisController = TextEditingController(text: calon['nis']);
    final TextEditingController nameController = TextEditingController(text: calon['nama']);
    final TextEditingController kelasController = TextEditingController(text: calon['kelas']);
    final TextEditingController nomorController = TextEditingController(text: calon['nomor']);
    final TextEditingController gambarController = TextEditingController(text: calon['gambar']);

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Edit Calon"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField('NIS', nisController, enabled: false),
                _buildTextField('Nama', nameController),
                _buildTextField('Kelas', kelasController),
                _buildTextField('Nomor', nomorController),
                _buildTextField('Gambar URL', gambarController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (_validateFields([nameController, kelasController, nomorController])) {
                  updateCalon(
                    nisController.text,
                    nameController.text,
                    kelasController.text,
                    nomorController.text,
                    gambarController.text,
                  );
                  Navigator.pop(ctx);
                } else {
                  _showErrorSnackBar('All fields are required');
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // Helper method to create text fields
  Widget _buildTextField(String label, TextEditingController controller, {bool enabled = true}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      enabled: enabled, // Control if the text field is editable
    );
  }

  // Validate fields
  bool _validateFields(List<TextEditingController> controllers) {
    for (var controller in controllers) {
      if (controller.text.isEmpty) {
        return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Calon'),
        backgroundColor: const Color.fromARGB(255, 56, 104, 67),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _calonList.length,
              itemBuilder: (context, index) {
                final calon = _calonList[index];
                return Card(
                  child: ListTile(
                    title: Text('${calon['nama']} (NIS: ${calon['nis']})'),
                    subtitle: Text('Kelas: ${calon['kelas']}, Nomor: ${calon['nomor']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showEditDialog(calon),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            deleteCalon(calon['nis']);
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
        tooltip: 'Add Calon',
        child: const Icon(Icons.add),
      ),
    );
  }
}
