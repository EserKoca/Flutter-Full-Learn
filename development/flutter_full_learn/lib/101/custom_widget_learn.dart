import 'package:flutter/material.dart';

class CustomWidgetLearn extends StatelessWidget {
  const CustomWidgetLearn({Key? key}) : super(key: key);

  final String title = 'Food';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Widget Learn')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SizedBox(
                width: double.infinity,
                child: CustomFootButton(title: title, onPressed: () {}),
              ),
            ),
          ),
          const SizedBox(height: 100),
          CustomFootButton(title: title, onPressed: () {}),
        ],
      ),
    );
  }
}

class _ColorsUtility {
  static const Color redColor = Colors.red;
  static const Color white = Colors.white;
}

class _PaddingUtility {
  static const EdgeInsets normalPadding = EdgeInsets.all(8.0);
  static const EdgeInsets normal2xPadding = EdgeInsets.all(16.0);
}

class CustomFootButton extends StatelessWidget {
  const CustomFootButton({
    Key? key,
    required this.title,
    required this.onPressed,
  }) : super(key: key);

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: _ColorsUtility.redColor,
        foregroundColor: _ColorsUtility.white,
        shape: const StadiumBorder(),
        padding: _PaddingUtility.normal2xPadding,
        textStyle: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
      child: Text(title),
    );
  }
}
