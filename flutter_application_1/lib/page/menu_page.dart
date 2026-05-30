import 'package:flutter/material.dart';
import 'suma_page.dart';
import 'resta_page.dart';
import 'multiplicacion_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  Widget boton(BuildContext context, String texto, IconData icono, Widget page) {
    return Card(
      child: ListTile(
        leading: Icon(icono, size: 30),
        title: Text(
          texto,
          style: const TextStyle(fontSize: 20),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú Principal"),
        centerTitle: true,
      ),

      // ✅ AQUÍ ESTÁ EL ARREGLO
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          boton(context, "Suma", Icons.add, const SumaPage()),
          boton(context, "Resta", Icons.remove, const RestaPage()),
          boton(context, "Multiplicación", Icons.close, const MultiplicacionPage()),
        ],
      ),
    );
  }
}