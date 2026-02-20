import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CounterModel>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        title: const Text(
          "Provider State Counter",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Provider Count",
              style: TextStyle(color: Colors.purple, fontSize: 24),
            ),
            Text("${model.count}", style: const TextStyle(fontSize: 120)),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "dec",
            backgroundColor: Colors.redAccent,
            onPressed: model.decrement,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            heroTag: "reset",
            backgroundColor: Colors.grey,
            onPressed: model.reset,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            heroTag: "inc",
            backgroundColor: Colors.greenAccent,
            onPressed: model.increment,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
