import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,  // Untuk membuat body meluas di belakang AppBar
      appBar: AppBar(
        title: const Text(
          'OSIS SMKN 1 KOTA BENGKULU',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        backgroundColor: Colors.transparent, // Transparansi penuh untuk AppBar
        elevation: 0,  // Menghilangkan shadow dari AppBar
        actions: [
          PopupMenuButton<String>(
            onSelected: (String value) {
              switch (value) {
                case 'Home':
                  Navigator.pushNamed(context, '/');
                  break;
              }
            },
            icon: const Icon(Icons.menu),
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(
                  value: 'Home',
                  child: ListTile(
                    leading: Icon(Icons.home, color: Colors.blueAccent),
                    title: Text('Home'),
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/bg.jpg'), // Path untuk background image
            fit: BoxFit.cover, // Untuk memastikan gambar memenuhi layar
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/logo.png', // Pastikan path ini benar
                    height: 120,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Pemilihan osis',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                  const SizedBox(height: 40), // Space below title
                  
                  // Pemilihan Ketua OSIS button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: const Color.fromARGB(2255, 93, 173, 226),
                      shadowColor: const Color.fromARGB(255, 109, 117, 124).withOpacity(0.5),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/loginpemilih');
                    },
                    child: const Text(
                      'Pemilihan Ketua OSIS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20), // Space between buttons

                  // Login admin button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: const Color.fromARGB(2255, 93, 173, 226),
                      shadowColor: const Color.fromARGB(255, 109, 117, 124).withOpacity(0.5),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: const Text(
                      'Login admin',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20), // Space between buttons

                  // Registrasi pemilih button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: const Color.fromARGB(2255, 93, 173, 226),
                      shadowColor: const Color.fromARGB(255, 109, 117, 124).withOpacity(0.5),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    child: const Text(
                      'Registrasi pemilih',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 45.0), // Jarak ke bawah
                  child: Text(
                    'by Habiburrahman AlGhiffary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
