import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  final ValueChanged<String> onValue;
  const MessageFieldBox({required this.onValue, super.key});

  @override
  Widget build(BuildContext context) {


final textController = TextEditingController();
final focusNode = FocusNode();

    final outLineInputBorder = const OutlineInputBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        topRight: Radius.circular(20),
        topLeft: Radius.circular(20),
      ),
      borderSide: BorderSide(color: Colors.transparent),
    );

    final inputDecoration = InputDecoration(
      hintText: 'Escribe un mensaje',
      border: outLineInputBorder,
      focusedBorder: outLineInputBorder,
      filled: true,
      suffixIcon: IconButton(icon: Icon(Icons.send_outlined), onPressed: () {
        final textValue = textController.text;
        onValue(textValue);
        textController.clear();
        focusNode.requestFocus();
      }),
      contentPadding: const EdgeInsets.all(10),
    );

    return TextFormField(
      onTapOutside: (event) {
        focusNode.unfocus();
      },
      controller: textController,
      focusNode: focusNode,
      decoration: inputDecoration,
      onFieldSubmitted: (value) {
        onValue(value);

        // este me limpia el input pero me quita el foco
        textController.clear();

        //esto me mantiene el foco del elemento
        focusNode.requestFocus();
      },
    );
  }
}
