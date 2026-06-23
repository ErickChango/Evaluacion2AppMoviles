import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(width: 300, child: formulario(context))),
    ); // Scaffold
  }

  Widget formulario(context) {
    TextEditingController correo = TextEditingController();
    TextEditingController contrasenia = TextEditingController();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset("assets/icons/login.png", width: 120, height: 120),
        const SizedBox(height: 16),
        TextField(
          controller: correo,
          decoration: const InputDecoration(
            labelText: "Correo",
            prefixIcon: Icon(Icons.email_outlined),
          ),
        ),
        TextField(
          controller: contrasenia,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: "Contraseña",
            prefixIcon: Icon(Icons.lock_outline),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => login(context, correo, contrasenia),
          label: const Text("Login"),
          icon: const Icon(Icons.login_outlined),
        ),
      ],
    ); // Column
  }

  Future<void> login(context, correo, contrasenia) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: correo.text,
        password: contrasenia.text,
      );

      Navigator.pushNamed(context, "/guardar");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }
}
