import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GuardarScreen extends StatelessWidget {
  const GuardarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const formulario(),
    ); // Scaffold
  }
}

//////////////////////////////////////////
class formulario extends StatefulWidget {
  const formulario({super.key});

  @override
  State<formulario> createState() => _formularioState();
}

class _formularioState extends State<formulario> {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();

  bool ver = false;

  void cambiarVer() {
    setState(() {
      ver = !ver;
    });
  }

  @override
  void dispose() {
    placa.dispose();
    marca.dispose();
    precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: placa,
              decoration: const InputDecoration(
                labelText: "Placa",
                prefixIcon: Icon(Icons.pin_outlined),
              ),
            ), // TextField
            TextField(
              controller: marca,
              decoration: const InputDecoration(
                labelText: "Marca",
                prefixIcon: Icon(Icons.directions_car_outlined),
              ),
            ), // TextField
            TextField(
              controller: precio,
              obscureText: ver,
              decoration: InputDecoration(
                labelText: "Precio",
                prefix: const Icon(Icons.price_change),
                suffix: IconButton(
                  onPressed: () => cambiarVer(),
                  icon: const Icon(Icons.remove_red_eye),
                ), // IconButton
              ), // InputDecoration
            ), // TextField
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => guardar(context, placa, marca, precio),
              child: const Text("Guardar"),
            ), // ElevatedButton
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/leer"),
              child: const Text("Leer"),
            ), // FilledButton
          ],
        ), // Column
      ), // SizedBox
    ); // Center
  }

  Future<void> guardar(BuildContext context, TextEditingController placa,
      TextEditingController marca, TextEditingController precio) async {
    DatabaseReference ref = FirebaseDatabase.instance.ref("autos");

    await ref.push().set({
      "placa": placa.text,
      "marca": marca.text,
      "precio": precio.text,
    });
  }
}
