import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class MultiplicacionPage extends StatefulWidget {
  const MultiplicacionPage({super.key});

  @override
  State<MultiplicacionPage> createState() => _MultiplicacionPageState();
}

class _MultiplicacionPageState extends State<MultiplicacionPage> {
  final n1 = TextEditingController();
  final n2 = TextEditingController();

  double resultado = 0;

  void multiplicar() {
    setState(() {
      resultado =
          (double.tryParse(n1.text) ?? 0) *
          (double.tryParse(n2.text) ?? 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Multiplicación (×)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: n1, label: "Número 1"),
            const SizedBox(height: 10),
            CustomTextField(controller: n2, label: "Número 2"),
            const SizedBox(height: 20),
            CustomButton(text: "Multiplicar ×", onPressed: multiplicar),
            const SizedBox(height: 20),
            Text("Resultado: $resultado", style: const TextStyle(fontSize: 28)),
          ],
        ),
      ),
    );
  }
}