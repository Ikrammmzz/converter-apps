import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../atoms/keypad_key/keypad_key.dart';

class NumericKeypad extends StatelessWidget {
  const NumericKeypad({super.key, required this.onKey});

  final ValueChanged<String> onKey;
  static const keys = ['7', '8', '9'];

  static const _numberKeys = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '.',
    '0',
    'backspace',
  ];

  @override
  Widget build(BuildContext context) {
    // Keyboard fisik mengirim aksi yang sama dengan tombol pada layar.
    final shortcuts = <ShortcutActivator, VoidCallback>{
      for (final key in _numberKeys)
        if (key != 'backspace')
          SingleActivator(
            LogicalKeyboardKey.findKeyByKeyId(key.codeUnitAt(0))!,
          ): () =>
              onKey(key),
      const SingleActivator(LogicalKeyboardKey.backspace): () =>
          onKey('backspace'),
      const SingleActivator(LogicalKeyboardKey.delete): () => onKey('clear'),
    };

    return CallbackShortcuts(
      bindings: shortcuts,
      child: Focus(autofocus: true, child: LayoutBuilder(builder: _buildGrid)),
    );
  }

  Widget _buildGrid(BuildContext context, BoxConstraints constraints) {
    final availableWidth = constraints.maxWidth;
    final columnGap = availableWidth < 300 ? 20.0 : 38.0;
    final keyWidth = (availableWidth - columnGap * 2) / 3;
    final keyHeight = keyWidth.clamp(58.0, 76.0);

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 14,
      crossAxisSpacing: columnGap,
      childAspectRatio: keyWidth / keyHeight,
      children: [
        for (final key in _numberKeys)
          KeypadKey(
            label: key == 'backspace' ? 'Hapus digit' : key,
            icon: key == 'backspace' ? Icons.backspace_outlined : null,
            onPressed: () => onKey(key),
          ),
      ],
    );
  }
}
