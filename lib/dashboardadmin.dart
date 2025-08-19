import 'package:flutter/material.dart';
import 'profil_page.dart'; // Import ProfilPage

class DashboardadminPage extends StatelessWidget {
  const DashboardadminPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Example admin account data (this should ideally come from a login system)
    const String adminId = '1234'; // NIS
    const String adminName = 'Famute'; // Name
    const String adminEmail = 'famute@gmail.com'; // Email
    const String adminPassword = '2'; // Password

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: const Color.fromARGB(255, 56, 104, 67),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 95, 169, 191),
              ),
              child: Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('images/logo_smk.png'),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color.fromARGB(255, 16, 16, 16)),
              title: const Text('Home'),
              onTap: () {
                Navigator.pushNamed(context, '/');
              },
            ),
            ListTile(
              leading: const Icon(Icons.people, color: Color.fromARGB(255, 14, 15, 15)),
              title: const Text('Pemilih'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/pemilih');
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Color.fromARGB(255, 10, 10, 10)),
              title: const Text('Calon'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/calon');
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_circle, color: Color.fromARGB(255, 13, 13, 14)),
              title: const Text('Profil'),
              onTap: () {
                Navigator.pop(context);
                // Pass the actual admin data to the ProfilPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfilPage(
                      adminId: adminId,
                      adminName: adminName,
                      adminEmail: adminEmail,
                      adminPassword: adminPassword,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart, color: Colors.blue),
              title: const Text('Hasil Voting'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/hasilVoting');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout'),
              onTap: () {
                _logout(context);
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/bg.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Column(
            children: [
              Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 280.0),
                  child: Text(
                    'Welcome to Admin Dashboard',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(122, 255, 255, 255),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    Navigator.pushReplacementNamed(context, '/');
  }
}
