import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexmap_edit/features/editor/cubit/editor_controller_cubit.dart';

class HexEditor extends StatefulWidget {
  const HexEditor({super.key});

  @override
  State<HexEditor> createState() => _HexEditorState();
}

class _HexEditorState extends State<HexEditor> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditorControllerCubit, EditorControllerState>(
      listener: (context, state) {
        controller.text = bitMatrixToBytes(state.matrix).map((a) => "0x${a.toRadixString(16)}").join(", ");
      },
      child: TextField(
        controller: controller,
        onChanged: (t) {
          final ctrl = context.read<EditorControllerCubit>();
          final err = ctrl.updateFromHex(t);
          if (err != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
          }
        },
      ),
    );
  }
}

List<int> bitMatrixToBytes(List<List<bool>> matrix) {
  final int width = matrix.length;
  final int height = matrix[0].length;

  assert(width % 8 == 0);

  final int bytesPerRow = width ~/ 8;
  final List<int> data = List<int>.filled(bytesPerRow * height, 0);

  for (int y = 0; y < height; y++) {
    for (int byteX = 0; byteX < bytesPerRow; byteX++) {
      int byte = 0;

      for (int bit = 0; bit < 8; bit++) {
        final int x = byteX * 8 + bit;
        if (matrix[x][y]) {
          byte |= (1 << bit);
        }
      }

      data[y * bytesPerRow + byteX] = byte;
    }
  }

  return data;
}
