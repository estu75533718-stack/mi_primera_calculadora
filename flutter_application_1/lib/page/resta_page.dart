import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class RestaPage extends StatefulWidget {
  const RestaPage({super.key});

  @override
  State<RestaPage> createState() => _RestaPageState();
}

class _RestaPageState extends State<RestaPage> {
  final n1 = TextEditingController();
  final n2 = TextEditingController();

  double resultado = 0;

  void restar() {
    setState(() {
      resultado =
          (double.tryParse(n1.text) ?? 0) -
          (double.tryParse(n2.text) ?? 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Resta (-)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: n1, label: "Número 1"),
            const SizedBox(height: 10),
            CustomTextField(controller: n2, label: "Número 2"),
            const SizedBox(height: 20),
            CustomButton(text: "Restar -", onPressed: restar),
            const SizedBox(height: 20),
            Text("Resultado: $resultado", style: const TextStyle(fontSize: 28)),
          ],
        ),
      ),
    );
  }
}