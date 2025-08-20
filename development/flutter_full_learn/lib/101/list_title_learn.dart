import 'package:flutter/material.dart';
import '../core/random_image.dart';

class ListTileLearn extends StatelessWidget {
  const ListTileLearn({Key? key}) : super(key: key);

  void _onTileTap(BuildContext context) {
    // TODO: Aksiyonunu burada uygula
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Tile tapped')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListTile Learn')),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: const [_ListTileCard()],
      ),
    );
  }
}

class _ListTileCard extends StatelessWidget {
  const _ListTileCard({Key? key}) : super(key: key);

  void _onTap(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Card tapped')));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _onTap(context),
        child: ListTile(
          // Sol tarafta görsel
          leading: const SizedBox(
            width: 48,
            height: 48,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              child: RandomImage(),
            ),
          ),
          // Başlık ve alt başlık
          title: const Text('How do you use your card?'),
          subtitle: const Text('Tap to see details'),
          // ListTile iç kenar boşlukları
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          // Daha kompakt görünüm
          dense: false,
          // Sağ tarafta ok ikonu
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
