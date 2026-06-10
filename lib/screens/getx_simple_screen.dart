import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sum_controller.dart';

class GetxSimpleScreen extends StatelessWidget {
  GetxSimpleScreen({super.key});

  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Initializing the controller
    final SimpleSumController controller = Get.put(SimpleSumController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("GetX Simple (GetBuilder)"),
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
                controller.calculateSum(a, b);
              },
              child: const Text("Add Numbers"),
            ),
            const SizedBox(height: 30),
            // GetBuilder listens for update() calls in the controller
            GetBuilder<SimpleSumController>(
              builder: (controller) {
                return Text(
                  "Result: ${controller.sum}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
