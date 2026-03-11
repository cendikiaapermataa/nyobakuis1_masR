import 'package:flutter/material.dart';
import '../models/user_models.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Header sesuai mockup
            const Text(
              "Login",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Text("Welcome back to MiniLens!"),
            const SizedBox(height: 30),

            // Field username
            TextField(
              controller: _userController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Field password
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password (3 Digit NIM)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol login
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String inputUsername = _userController.text;
                  String inputPassword = _passController.text;

                  try {
                    // Mencari user yang username dan password-nya cocok
                    // Di user_models.dart, password-mu adalah '011'
                    User userFind = allUsers.firstWhere(
                      (data) =>
                          data.username == inputUsername &&
                          data.password == inputPassword,
                    );

                    // REDIRECT: Menggunakan pushReplacementNamed agar tidak bisa back ke login
                    Navigator.pushReplacementNamed(
                      context,
                      '/homeScreen',
                      arguments: userFind.nama, // Kirim nama lengkap ke Home
                    );
                  } catch (e) {
                    // Feedback jika login gagal
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Login Gagal! Cek kembali username & NIM Anda.',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
