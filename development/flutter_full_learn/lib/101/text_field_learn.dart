import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../product/language/language_items.dart';

class TextFieldLearn extends StatefulWidget {
  const TextFieldLearn({Key? key}) : super(key: key);

  @override
  State<TextFieldLearn> createState() => _TextFieldLearnState();
}

class _TextFieldLearnState extends State<TextFieldLearn> {
  final GlobalKey _key = GlobalKey();

  final FocusNode focusNodeTextFieldOne = FocusNode();
  final FocusNode focusNodeTextFieldTwo = FocusNode();

  @override
  void dispose() {
    // FocusNode'ları serbest bırakmak için dispose ekledik
    focusNodeTextFieldOne.dispose();
    focusNodeTextFieldTwo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TextField Learn")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            children: [
              TextField(
                maxLength: 20,
                buildCounter:
                    (
                      BuildContext context, {
                      required int currentLength,
                      required bool isFocused,
                      required int? maxLength,
                    }) {
                      return _animatedContainer(currentLength);
                    },
                keyboardType: TextInputType.emailAddress,
                autofocus: true,
                autofillHints: const [AutofillHints.email],
                focusNode: focusNodeTextFieldOne,
                inputFormatters: [TextProjectInputFormatter.formatter],
                textInputAction: TextInputAction.next,
                decoration: _InputDecoratorUtility.emailInput,
              ),
              const SizedBox(height: 16),
              TextFormField(
                focusNode: focusNodeTextFieldTwo,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Multi-line Text",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AnimatedContainer _animatedContainer(int? currentLength) {
    return AnimatedContainer(
      key: _key,
      duration: const Duration(milliseconds: 500),
      height: 10,
      width: 10.0 * (currentLength ?? 0),
      color: Colors.green,
    );
  }
}

class TextProjectInputFormatter {
  static final TextInputFormatter formatter = TextInputFormatter.withFunction((
    oldValue,
    newValue,
  ) {
    // "a" yazıldığında eski değeri koru
    if (newValue.text.endsWith("a")) {
      return oldValue;
    }
    return newValue;
  });
}

class _InputDecoratorUtility {
  static const InputDecoration emailInput = InputDecoration(
    prefixIcon: Icon(Icons.mail),
    border: OutlineInputBorder(),
    labelText: LanguageItems.mailTitle,
  );
}
