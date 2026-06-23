import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  RegistroScreen({super.key});

  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasenia = TextEditingController();
  final TextEditingController nick = TextEditingController();
  final TextEditingController edad = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(width: 300, child: formulario(context))),
    ); // Scaffold
  }

  Widget formulario(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset("assets/icons/registro.png", width: 30),
        TextField(controller: correo),
        TextField(controller: contrasenia),
        TextField(controller: nick),
        TextField(controller: edad),
        FilledButton.icon(
          onPressed: () => registro(context, correo, contrasenia),
          label: Text("Registro"),
          icon: Image.asset("assets/icons/registro.png", width: 30),
        ),
      ],
    ); // Column
  }

  Future<void> registro(BuildContext context,
      TextEditingController correo, TextEditingController contrasenia) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: correo.text,
        password: contrasenia.text,
      );

      Navigator.pushNamed(context, "/guardar");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');

        showDialog(context: context, builder: (context) =>
          AlertDialog(
            title: Text("ERROR"),
            content: Text("El correo ya está en uso"),
          ),); // AlertDialog
      }
    } catch (e) {
      print(e);
    }
  }
}
