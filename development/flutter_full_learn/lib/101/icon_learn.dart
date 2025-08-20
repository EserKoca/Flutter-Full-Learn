import 'package:flutter/material.dart';

class IconLearnView extends StatelessWidget {
  const IconLearnView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Tema tabanlı renk (güncel API: colorScheme)
            IconButton(
              onPressed: () {},
              tooltip: 'Message (theme)',
              icon: Icon(
                Icons.message_outlined,
                color: Theme.of(context).colorScheme.onBackground,
                size: IconSizes.small2x,
              ),
            ),
            const SizedBox(height: 32),
            // Özel renk ve boyut
            IconButton(
              onPressed: () {},
              tooltip: 'Message (froly)',
              icon: const Icon(
                Icons.message_outlined,
                color: AppColors.froly,
                size: IconSizes.small,
              ),
            ),
            const SizedBox(height: 16),
            // Bir örnek daha: farklı boyut
            IconButton(
              onPressed: () {},
              tooltip: 'Message (froly bigger)',
              icon: const Icon(
                Icons.message_outlined,
                color: AppColors.froly,
                size: IconSizes.medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IconSizes {
  static const double small = 40;
  static const double medium = 56;
  static const double small2x = 80;
}

class AppColors {
  static const Color froly = Color(0xffED617A);
}
