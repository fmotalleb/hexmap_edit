import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'editor_controller_state.dart';

class EditorControllerCubit extends Cubit<EditorControllerState> {
  EditorControllerCubit() : super(EditorControllerInitial());
  void togglePixel(int x, int y) {
    final newMatrix = List<List<bool>>.generate(state.matrix.length, (i) => List<bool>.from(state.matrix[i]));
    newMatrix[x][y] = !newMatrix[x][y];
    emit(EditorControllerPixelToggled(x: x, y: y, matrix: newMatrix));
  }

  String? updateFromHex(String hex) {
    final arr = hex.split(",").map((e) => int.tryParse(e.trim())).toList();
    if (arr.any((e) => e == null)) {
      return "Invalid hex input";
    }
    final data = arr.cast<int>().toList();
    final newMatrix = bytesToBitMatrix(data: data, width: state.width(), height: state.height());
    emit(EditorControllerMatrixUpdated(matrix: newMatrix));
    return null;
  }
}

List<List<bool>> bytesToBitMatrix({
  required List<int> data,
  required int width, // in pixels
  required int height, // in pixels
}) {
  final int bytesPerRow = width ~/ 8;
  assert(width % 8 == 0);
  assert(data.length == bytesPerRow * height);

  final matrix = List.generate(width, (_) => List<bool>.filled(height, false));

  for (int y = 0; y < height; y++) {
    for (int byteX = 0; byteX < bytesPerRow; byteX++) {
      final int byte = data[y * bytesPerRow + byteX];

      for (int bit = 0; bit < 8; bit++) {
        final int x = byteX * 8 + bit;
        matrix[x][y] = (byte & (1 << bit)) != 0;
      }
    }
  }

  return matrix;
}
