import 'package:flutter/material.dart';

class ButtonLearn extends StatelessWidget {
  const ButtonLearn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Button Learn')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // TextButton – pressed -> yeşil zemin / beyaz yazı, normal -> beyaz zemin / siyah yazı
              TextButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(MaterialState.pressed))
                      return Colors.green;
                    return Colors.white;
                  }),
                  foregroundColor: MaterialStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(MaterialState.pressed))
                      return Colors.white;
                    return Colors.black87;
                  }),
                  padding: MaterialStateProperty.all(
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                child: Text('Save', style: theme.textTheme.titleMedium),
              ),

              const SizedBox(height: 12),

              // Disabled ElevatedButton (örn. form geçersizken)
              const ElevatedButton(onPressed: null, child: Text('Disabled')),

              const SizedBox(height: 12),

              // IconButton örneği
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.abc_rounded),
                tooltip: 'Icon button',
              ),

              const SizedBox(height: 12),

              // FloatingActionButton
              FloatingActionButton(
                onPressed: () {
                  // servis isteği at
                  // sayfanın rengini düzenle
                },
                tooltip: 'Add',
                child: const Icon(Icons.add),
              ),

              const SizedBox(height: 12),

              // OutlinedButton – arka plan + padding
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const SizedBox(
                  width: 200,
                  child: Center(child: Text('Outlined')),
                ),
              ),

              const SizedBox(height: 12),

              // OutlinedButton.icon
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.abc),
                label: const Text('With Icon'),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // InkWell – custom dokunma alanı
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text('custom'),
                ),
              ),

              const SizedBox(height: 12),

              // Görsel boşluk
              Container(
                height: 120,
                width: double.infinity,
                color: Colors.grey.shade200,
              ),

              const SizedBox(height: 12),

              // Büyük, yuvarlatılmış "Place Bid" düğmesi
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                child: Text('Place Bid', style: theme.textTheme.headlineSmall),
              ),

              const SizedBox(height: 16),

              // Kenar örnekleri (Borders)
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(20),
                    ),
                    child: const Icon(Icons.play_arrow),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text('Rounded 28'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
