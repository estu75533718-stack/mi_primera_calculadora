import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class SumaPage extends StatefulWidget {
  const SumaPage({super.key});

  @override
  State<SumaPage> createState() => _SumaPageState();
}

class _SumaPageState extends State<SumaPage> {
  final n1 = TextEditingController();
  final n2 = TextEditingController();

  double resultado = 0;

  void sumar() {
    setState(() {
      resultado =
          (double.tryParse(n1.text) ?? 0) +
          (double.tryParse(n2.text) ?? 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Suma (+)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: n1, label: "Número 1"),
            const SizedBox(height: 10),
            CustomTextField(controller: n2, label: "Número 2"),
            const SizedBox(height: 20),
            CustomButton(text: "Sumar +", onPressed: sumar),
            const SizedBox(height: 20),
            Text("Resultado: $resultado", style: const TextStyle(fontSize: 28)),
          ],
        ),
      ),
    );
  }
}