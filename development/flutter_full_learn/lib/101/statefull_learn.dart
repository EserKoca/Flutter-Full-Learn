import 'package:flutter/material.dart';
import '../product/counter_hello_button.dart';
import '../product/language/language_items.dart';

class StatefulLearn extends StatefulWidget {
  const StatefulLearn({Key? key}) : super(key: key);

  @override
  State<StatefulLearn> createState() => _StatefulLearnState();
}

class _StatefulLearnState extends State<StatefulLearn> {
  int _countValue = 0;

  void _updateCounter(bool isIncrement) {
    setState(() {
      _countValue += isIncrement ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(LanguageItems.welcomeTitle)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _incrementButton(),
          const SizedBox(width: 12),
          _decrementButton(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '$_countValue',
              // headline2 deprecated -> displayMedium (Material 3)
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Placeholder(),
            const SizedBox(height: 16),
            const CounterHelloButton(),
          ],
        ),
      ),
    );
  }

  FloatingActionButton _incrementButton() {
    debugPrint('increment pressed');
    return FloatingActionButton(
      heroTag: 'fab_inc',
      onPressed: () => _updateCounter(true),
      child: const Icon(Icons.add),
    );
  }

  FloatingActionButton _decrementButton() {
    return FloatingActionButton(
      heroTag: 'fab_dec',
      onPressed: () => _updateCounter(false),
      child: const Icon(Icons.remove),
    );
  }
}
