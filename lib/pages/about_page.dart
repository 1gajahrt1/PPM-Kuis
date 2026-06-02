import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Image.asset('assets/images/customerService.png', height: 180),
            const Text('FAQ\n\nPanduan Penggunaan\n\nKontak Dukungan')
          ]
        )
      )
    );
}
