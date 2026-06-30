import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DepositosScreen extends StatelessWidget {
  const DepositosScreen({super.key});

  Future<List<dynamic>> cargarDepositos() async {
    final response = await http.get(
      Uri.parse('https://jritsqmet.github.io/web-api/depositos.json'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return [];
  }

  void mostrarDetalle(BuildContext context, Map<String, dynamic> item) {
    final origen = item['origen'] as Map<String, dynamic>;
    final destino = item['destino'] as Map<String, dynamic>;
    final detalles = item['detalles'] as Map<String, dynamic>;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(item['banco']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('ID: ${item['id']}'),
              Text('Fecha: ${item['fecha']}'),
              Text('Monto: \$${item['monto']}'),
              Text('Estado: ${detalles['estado']}'),
              Text('Método: ${detalles['método_pago']}'),
              const Divider(),
              const Text('Origen:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Nombre: ${origen['nombre']}'),
              Text('Cuenta: ${origen['número_cuenta']}'),
              Text('Banco: ${origen['banco_origen']}'),
              const Divider(),
              const Text('Destino:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Nombre: ${destino['nombre']}'),
              Text('Cuenta: ${destino['número_cuenta']}'),
              Text('Banco: ${destino['banco_destino']}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Depósitos')),
      body: FutureBuilder<List<dynamic>>(
        future: cargarDepositos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay datos.'));
          }

          final depositos = snapshot.data!;

          return ListView.builder(
            itemCount: depositos.length,
            itemBuilder: (context, index) {
              final item = depositos[index] as Map<String, dynamic>;
              final imagen =
                  item['detalles']['imagen_comprobante'] as String;

              return ListTile(
                leading: Image.network(
                  imagen,
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stack) =>
                      const Icon(Icons.account_balance),
                ),
                title: Text(item['banco']),
                subtitle: Text('\$${item['monto']}'),
                onTap: () => mostrarDetalle(context, item),
              );
            },
          );
        },
      ),
    );
  }
}
