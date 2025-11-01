import 'package:flutter/material.dart';
import 'info_screen.dart';
import '../widgets/custom_button.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _multiplyCounter() {
    setState(() {
      _counter *= 2;
    });
  }

  void _divideCounter() {
    setState(() {
      if (_counter != 0) {
        _counter ~/= 2;
      }
    });
  }

  void _navigateToInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InfoScreen()),
    );
  }

  Color _getCounterColor() {
    if (_counter > 0) return Colors.green;
    if (_counter < 0) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.homeTitle),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _navigateToInfo,
            tooltip: 'Developer Info',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valor Actual:',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: _getCounterColor(),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _counter.isEven ? 'Par 🎉' : 'Impar 🔥',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CustomButton(
            icon: Icons.add,
            tooltip: 'Sumar',
            onPressed: _incrementCounter,
            backgroundColor: Colors.green,
          ),
          const SizedBox(height: 10),
          CustomButton(
            icon: Icons.remove,
            tooltip: 'Restar',
            onPressed: _decrementCounter,
            backgroundColor: Colors.red,
          ),
          const SizedBox(height: 10),
          CustomButton(
            icon: Icons.refresh,
            tooltip: 'Resetear',
            onPressed: _resetCounter,
            backgroundColor: Colors.orange,
          ),
          const SizedBox(height: 10),
          CustomButton(
            icon: Icons.close,
            tooltip: 'Multiplicar',
            onPressed: _multiplyCounter,
            backgroundColor: Colors.blue,
          ),
          const SizedBox(height: 10),
          CustomButton(
            icon: Icons.percent,
            tooltip: 'Dividir',
            onPressed: _divideCounter,
            backgroundColor: Colors.purple,
          ),
          const SizedBox(height: 10),
         
        ],
      ),
    );
  }
}