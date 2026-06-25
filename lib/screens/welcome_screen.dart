import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final Function cambiarTema;
  const WelcomeScreen(this.cambiarTema, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => cambiarTema(),
            icon: const Icon(Icons.brightness_1),
          )
        ], // IconButton // AppBar
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
                "https://4kwallpapers.com/images/walls/thumbs_2t/26357.jpg"),
            fit: BoxFit.cover,
          ), // DecorationImage
        ), // BoxDecoration
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/login"),
                child: const Text("Login"),
              ), // ElevatedButton
              FilledButton(
                onPressed: () => Navigator.pushNamed(context, "/registro"),
                child: const Text("Registro"),
              ), // FilledButton
            ],
          ),
        ), // Center
      ), // Container
    ); // Scaffold
  }
}
