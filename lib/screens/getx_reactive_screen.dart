import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sum_controller.dart';

class GetxReactiveScreen extends StatelessWidget {
  GetxReactiveScreen({super.key});

  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Initializing the controller
    final ReactiveSumController controller = Get.put(ReactiveSumController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("GetX Reactive (Obx)"),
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
            // Obx automatically rebuilds when any .obs variable inside it changes
            Obx(() => Text(
                  "Result: ${controller.sum.value}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
                )),
          ],
        ),
      ),
    );
  }
}
