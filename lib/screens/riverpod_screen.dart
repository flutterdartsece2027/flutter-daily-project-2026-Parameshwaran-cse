import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sum_provider.dart';

class RiverpodScreen extends ConsumerWidget {
  RiverpodScreen({super.key});

  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watching the provider to get the current sum
    final sum = ref.watch(sumProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riverpod Implementation"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 1"),
            ),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 2"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                int a = int.tryParse(num1Controller.text) ?? 0;
                int b = int.tryParse(num2Controller.text) ?? 0;
                // Calling the method in the notifier
                ref.read(sumProvider.notifier).calculateSum(a, b);
              },
              child: const Text("Add Numbers (Riverpod)"),
            ),
            const SizedBox(height: 30),
            Text(
              "Result: $sum",
              style: const TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.bold, 
                color: Colors.teal
              ),
            ),
          ],
        ),
      ),
    );
  }
}
