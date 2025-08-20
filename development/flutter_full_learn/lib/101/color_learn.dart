import 'package:flutter/material.dart';

class ColorLearn extends StatelessWidget {
  const ColorLearn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Color Learn")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Hata rengi örneği
          Text(
            'Error Color Text',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          const SizedBox(height: 16),

          // ColorsItems.purchase kullanımı
          Container(
            width: 100,
            height: 100,
            color: ColorsItems.purchase,
            child: const Center(child: Text("Purchase")),
          ),
          const SizedBox(height: 16),

          // ColorsItems.sulu kullanımı
          Container(
            width: 100,
            height: 100,
            color: ColorsItems.sulu,
            child: const Center(child: Text("Sulu")),
          ),
        ],
      ),
    );
  }
}

class ColorsItems {
  static const Color purchase = Color(0xffEDBF61);
  static const Color sulu = Color.fromRGBO(198, 237, 97, 1);
}
