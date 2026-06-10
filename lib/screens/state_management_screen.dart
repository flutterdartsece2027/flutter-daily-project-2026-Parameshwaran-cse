import 'package:flutter/material.dart';
import 'getx_simple_screen.dart';
import 'getx_reactive_screen.dart';
import 'redux_screen.dart';
import 'riverpod_screen.dart';

class StateManagementScreen extends StatelessWidget {
  const StateManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("State Management Gallery"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildOption(
            context,
            title: "GetX Simple",
            subtitle: "Using GetBuilder & update()",
            icon: Icons.calculate,
            color: Colors.blue,
            screen: GetxSimpleScreen(),
          ),
          const SizedBox(height: 15),
          _buildOption(
            context,
            title: "GetX Reactive",
            subtitle: "Using .obs & Obx()",
            icon: Icons.bolt,
            color: Colors.lightBlue,
            screen: GetxReactiveScreen(),
          ),
          const SizedBox(height: 15),
          _buildOption(
            context,
            title: "Redux",
            subtitle: "Using Store, Actions & Reducers",
            icon: Icons.layers,
            color: Colors.deepPurple,
            screen: ReduxScreen(),
          ),
          const SizedBox(height: 15),
          _buildOption(
            context,
            title: "Riverpod",
            subtitle: "Using Providers & ConsumerWidget",
            icon: Icons.waves,
            color: Colors.teal,
            screen: RiverpodScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required Widget screen}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        ),
      ),
    );
  }
}
