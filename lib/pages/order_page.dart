import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class OrderPage extends StatefulWidget {
  final MenuItem menu;
  const OrderPage({super.key, required this.menu});
  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final q = TextEditingController();
  int total = 0;
  @override
  Widget build(BuildContext c) => Scaffold(
      appBar: AppBar(title: const Text('Detail Order')),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Image.asset('assets/images/piring.jfif', height: 180),
            Text(widget.menu.name),
            Text('deskeripsi:makanan'),
            Text('Harga: Rp ${widget.menu.price}'),
            TextField(controller: q, keyboardType: TextInputType.number),
            ElevatedButton(
                onPressed: () {
                },
                child: const Text('Upvote')),
                ElevatedButton(
                onPressed: () {
                },
                child: const Text('Dwonvote')),                
            ElevatedButton(
                onPressed: () {
                  setState(() =>
                      total = (int.tryParse(q.text) ?? 0) * widget.menu.price);
                },
                child: const Text('Submit')),
            Text('Total Harga: Rp $total')
          ])));
}
