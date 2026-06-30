import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class TransferenciasScreen extends StatefulWidget {
  const TransferenciasScreen({super.key});

  @override
  State<TransferenciasScreen> createState() => _TransferenciasScreenState();
}

class _TransferenciasScreenState extends State<TransferenciasScreen> {
  final TextEditingController idTransferencia = TextEditingController();
  final TextEditingController destinatario = TextEditingController();
  final TextEditingController monto = TextEditingController();

  @override
  void dispose() {
    idTransferencia.dispose();
    destinatario.dispose();
    monto.dispose();
    super.dispose();
  }

  Future<void> guardar() async {
    if (idTransferencia.text.isEmpty ||
        destinatario.text.isEmpty ||
        monto.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Campos vacíos'),
          content: const Text('Completa todos los campos.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final ref = FirebaseDatabase.instance.ref('transferencias');
    await ref.push().set({
      'id_transferencia': idTransferencia.text.trim(),
      'destinatario': destinatario.text.trim(),
      'monto': monto.text.trim(),
    });

    if (!mounted) return;
    idTransferencia.clear();
    destinatario.clear();
    monto.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Éxito'),
        content: const Text('Transferencia guardada.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transferencias')),
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: idTransferencia,
                decoration:
                    const InputDecoration(labelText: 'ID de Transferencia'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: destinatario,
                decoration:
                    const InputDecoration(labelText: 'Nombre del Destinatario'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: monto,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Monto'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: guardar,
                child: const Text('Transferir'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
