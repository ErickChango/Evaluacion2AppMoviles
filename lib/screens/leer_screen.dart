import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class LeerScreen extends StatelessWidget {
  const LeerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const lista(),
    ); // Scaffold
  }
}

Future<List<dynamic>> leerFire() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('autos/').get();

  if (snapshot.exists) {
    return snapshot.children
        .where((child) => child.value is Map)
        .map((child) {
          final data = Map.from(child.value as Map);
          return {
            "placa": data['placa'] ?? '',
            "marca": data['marca'] ?? '',
            "precio": data['precio'] ?? '',
          };
        })
        .toList();
  } else {
    return [];
  }
}

//////////////////////////////////////////
class lista extends StatefulWidget {
  const lista({super.key});

  @override
  State<lista> createState() => _listaState();
}

class _listaState extends State<lista> {
  List data = [];

  Future<void> cargarDatos() async {
    final fetchData = await leerFire();
    setState(() {
      data = fetchData;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: leerFire(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasData) {
          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final auto = data[index];

              return ListTile(
                title: Text(auto['placa']),
                trailing: IconButton(
                  onPressed: () => eliminar(auto['placa'], index),
                  icon: const Icon(Icons.delete),
                ), // IconButton
              ); // ListTile
            },
          ); // ListView.builder
        } else {
          return const Text("no hay datos");
        }
      },
    ); // FutureBuilder
  }

  Future<void> eliminar(placa, index) async {
    final ref = FirebaseDatabase.instance.ref('autos');
    final snapshot = await ref.orderByChild('placa').equalTo(placa).get();

    if (snapshot.exists) {
      for (final child in snapshot.children) {
        await child.ref.remove();
      }
    }

    setState(() {
      data.removeAt(index);
    });
  }
}
