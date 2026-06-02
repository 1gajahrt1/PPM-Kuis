import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final u = TextEditingController();
  final p = TextEditingController();
  @override
  Widget build(BuildContext c) => Scaffold(
      body: Center(
          child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                Image.asset('assets/images/upnLogo.png', height: 120),
                const SizedBox(height: 20),
                TextField(
                    controller: u,
                    decoration: const InputDecoration(labelText: 'Username')),
                TextField(
                    controller: p,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password')),
                ElevatedButton(
                    onPressed: () => Navigator.pushReplacement(
                        c,
                        MaterialPageRoute(
                            builder: (_) => HomePage(username: u.text))),
                    child: const Text('Login'))
              ]))));
}
