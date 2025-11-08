import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

Future<Color?> pickColor(BuildContext context, Color selectedColor) async {
  Color? pickedColor = selectedColor;

  return await showDialog<Color>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Pick a Color'),
      content: BlockPicker(
        pickerColor: selectedColor,
        onColorChanged: (color) {
          pickedColor = color;
        },
      ),
      actions: [
        TextButton(
          child: const Text('CANCEL'),
          onPressed: () => Navigator.of(context).pop(null),
        ),
        TextButton(
          child: const Text('SELECT'),
          onPressed: () {
            Navigator.of(context).pop(pickedColor);
          },
        ),
      ],
    ),
  );
}
