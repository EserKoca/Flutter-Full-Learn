import 'package:flutter/material.dart';

class ListViewLearn extends StatefulWidget {
  const ListViewLearn({Key? key}) : super(key: key);

  @override
  State<ListViewLearn> createState() => _ListViewLearnState();
}

class _ListViewLearnState extends State<ListViewLearn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView Learn')),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Başlık (headline1 deprecated -> displayLarge)
          FittedBox(
            child: Text(
              'Merhaba',
              style: Theme.of(context).textTheme.displayLarge,
              maxLines: 1,
            ),
          ),
          Container(color: Colors.red, height: 300),
          const Divider(),

          // Yatay kaydırmalı içerik (sabit yükseklikli)
          SizedBox(
            height: 300,
            child: ListView(
              shrinkWrap: true,
              primary: false,
              scrollDirection: Axis.horizontal,
              children: const [
                // Örnek kart + bloklar
                _ColorBlock(width: 150, color: Colors.green, child: Card()),
                _ColorBlock(width: 100, color: Colors.white),
                _ColorBlock(width: 100, color: Colors.green),
                _ColorBlock(width: 100, color: Colors.white),
                _ColorBlock(width: 100, color: Colors.green),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.close)),

          // Tekrar eden bölüm
          FittedBox(
            child: Text(
              'Merhaba',
              style: Theme.of(context).textTheme.displayLarge,
              maxLines: 1,
            ),
          ),
          Container(color: Colors.red, height: 300),
          const Divider(),

          // Yatay liste (shrinkWrap ve primary ayarlı)
          SizedBox(
            height: 300,
            child: ListView(
              shrinkWrap: true,
              primary: false,
              scrollDirection: Axis.horizontal,
              children: const [
                _ColorBlock(width: 100, color: Colors.green),
                _ColorBlock(width: 100, color: Colors.white),
                _ColorBlock(width: 100, color: Colors.green),
                _ColorBlock(width: 100, color: Colors.white),
                _ColorBlock(width: 100, color: Colors.green),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.close)),

          const _ListDemo(),
        ],
      ),
    );
  }
}

class _ColorBlock extends StatelessWidget {
  const _ColorBlock({
    Key? key,
    required this.width,
    required this.color,
    this.child,
  }) : super(key: key);

  final double width;
  final Color color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      color: color,
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _ListDemo extends StatefulWidget {
  const _ListDemo({Key? key}) : super(key: key);

  @override
  State<_ListDemo> createState() => __ListDemoState();
}

class __ListDemoState extends State<_ListDemo> {
  @override
  void initState() {
    super.initState();
    debugPrint('hello');
  }

  @override
  void dispose() {
    debugPrint('exit');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Burada gerçek bir içerik göstermek istersen Placeholder yerine
    // ListView.builder ya da başka bir widget kullanabilirsin.
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Placeholder(fallbackHeight: 120),
    );
  }
}
