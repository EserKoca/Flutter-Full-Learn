import 'package:flutter/material.dart';

class StatelessLearn extends StatelessWidget {
  const StatelessLearn({Key? key}) : super(key: key);

  final String text2 = "veli";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless Learn')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitleTextWidget(text: text2),
            const TitleTextWidget(text: "veli2"),
            const _Gap(),
            const TitleTextWidget(text: "veli3"),
            const _Gap(),
            const TitleTextWidget(text: "veli4"),
            const _Gap(),
            const _CustomContainer(),
            const _Gap(),
          ],
        ),
      ),
    );
  }
}

class _Gap extends StatelessWidget {
  const _Gap({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const SizedBox(height: 12);
}

class _CustomContainer extends StatelessWidget {
  const _CustomContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Boyut verilmediği için görünmeyen container düzeltildi.
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class TitleTextWidget extends StatelessWidget {
  const TitleTextWidget({Key? key, required this.text}) : super(key: key);

  final String text;

  @override
  Widget build(BuildContext context) {
    // headline3 (deprecated) yerine titleLarge kullanıldı
    return Text(text, style: Theme.of(context).textTheme.titleLarge);
  }
}
