import 'package:flutter/material.dart';
import '../data/listmenu.dart';
import 'about_page.dart';
import 'order_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});
  @override
  Widget build(BuildContext c) => Scaffold(
      appBar: AppBar(title: const Text('Home'), actions: [
        IconButton(
            onPressed: () => Navigator.pushReplacement(
                c, MaterialPageRoute(builder: (_) => const LoginPage())),
            icon: const Icon(Icons.logout))
      ]),
      body: Column(children: [
        Text('Selamat Datang, $username!'),
        TextButton(
            onPressed: () => Navigator.push(
                c, MaterialPageRoute(builder: (_) => const AboutPage())),
            child: const Text('About')),
             
        Expanded(
            child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (c, i) {
                  final m = menuItems[i];
                  return Card(
                      child: ListTile(
                          leading: Image.asset('assets/images/piring.jfif'),
                          title: Text(m.name),
                          subtitle: Text('Rp ${m.price}'),
                          trailing: ElevatedButton(
                              onPressed: () => Navigator.push(
                                  c,
                                  MaterialPageRoute(
                                      builder: (_) => OrderPage(menu: m))),
                              child: const Text('Pesan')
                              
                              )
                            )
                          );
                }))
      ]));
}
