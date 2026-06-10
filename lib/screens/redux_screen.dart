import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';
import '../redux/sum_state.dart';

class ReduxScreen extends StatelessWidget {
  ReduxScreen({super.key});

  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  // Create the store specifically for this screen or use a global one
  final store = Store<SumState>(
    sumReducer,
    initialState: SumState.initial(),
  );

  @override
  Widget build(BuildContext context) {
    return StoreProvider<SumState>(
      store: store,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Redux Implementation"),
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
              // Dispatching the action
              StoreConnector<SumState, VoidCallback>(
                converter: (store) {
                  return () {
                    int a = int.tryParse(num1Controller.text) ?? 0;
                    int b = int.tryParse(num2Controller.text) ?? 0;
                    store.dispatch(CalculateSumAction(a, b));
                  };
                },
                builder: (context, callback) {
                  return ElevatedButton(
                    onPressed: callback,
                    child: const Text("Add Numbers (Redux)"),
                  );
                },
              ),
              const SizedBox(height: 30),
              // Displaying the state
              StoreConnector<SumState, String>(
                converter: (store) => store.state.sum.toString(),
                builder: (context, sum) {
                  return Text(
                    "Result: $sum",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
