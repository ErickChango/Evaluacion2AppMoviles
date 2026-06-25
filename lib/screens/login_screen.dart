import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasenia = TextEditingController();
  bool ver = false;

  void cambiarVer() {
    setState(() {
      ver = !ver;
    });
  }

  @override
  void dispose() {
    correo.dispose();
    contrasenia.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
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
                obscureText: !ver,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffix: IconButton(
                    onPressed: () => cambiarVer(),
                    icon: const Icon(Icons.remove_red_eye),
                  ), // IconButton
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => login(context, correo, contrasenia),
                label: const Text("Login"),
                icon: const Icon(Icons.login_outlined),
              ),
            ],
          ), // Column
        ),
      ), // Center
    ); // Scaffold
  }

  Future<void> login(BuildContext context, TextEditingController correo,
      TextEditingController contrasenia) async {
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
