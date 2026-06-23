import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GuardarScreen extends StatelessWidget {
  const GuardarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: formulario(context),
    ); // Scaffold
  }

  Widget formulario(context) {
    TextEditingController placa = TextEditingController();
    TextEditingController marca = TextEditingController();
    TextEditingController precio = TextEditingController();

    return Center(
      child: SizedBox(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: placa,  decoration: const InputDecoration(labelText: "Placa",  prefixIcon: Icon(Icons.pin_outlined))),
            TextField(controller: marca,  decoration: const InputDecoration(labelText: "Marca",  prefixIcon: Icon(Icons.directions_car_outlined))),
            TextField(controller: precio, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Precio", prefixIcon: Icon(Icons.attach_money))),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => guardar(context, placa, marca, precio),
              child: const Text("Guardar"),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, "/leer"),
              child: const Text("Leer"),
            ), // OutlinedButton
          ],
        ), // Column
      ), // Container
    ); // Center
  }

  Future<void> guardar(context, placa, marca, precio) async {
    DatabaseReference ref = FirebaseDatabase.instance.ref("autos");

    await ref.push().set({
      "placa": placa.text,
      "marca": marca.text,
      "precio": precio.text,
    });
  }
}
