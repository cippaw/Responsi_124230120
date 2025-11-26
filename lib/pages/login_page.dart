import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_flight/pages/register_page.dart';
import 'package:space_flight/pages/root_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final users = SharedPreferences.getInstance();
    final session = SharedPreferences.getInstance();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailC,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passC,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Login"),
              onPressed: () {
                final email = emailC.text.trim();
                final pass = passC.text;

                if (!users.containsKey(email)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Email tidak terdaftar")),
                  );
                  return;
                }

                if (users.get(email) != pass) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Password salah")),
                  );
                  return;
                }

                session.put('loggedInUser', email);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RootPage()),
                );
              },
            ),
            TextButton(
              child: const Text("Belum punya akun? Register"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
