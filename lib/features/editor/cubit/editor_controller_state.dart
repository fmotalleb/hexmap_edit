part of 'editor_controller_cubit.dart';

@immutable
sealed class EditorControllerState extends Equatable {
  final List<List<bool>> matrix;
  const EditorControllerState({this.matrix = const []});

  int width() => matrix.length;
  int height() => matrix.isNotEmpty ? matrix[0].length : 0;
  bool getPixel(int x, int y) {
    if (matrix.isEmpty) {
      return false;
    }
    if (matrix.length <= x || matrix[y].length <= y) {
      return false;
    }
    return matrix[x][y];
  }

  @override
  List<Object?> get props => [matrix];
}

final class EditorControllerInitial extends EditorControllerState {
  EditorControllerInitial() : super(matrix: List.generate(128, (_) => List.filled(64, false)));
}

final class EditorControllerSizeChanged extends EditorControllerState {
  const EditorControllerSizeChanged({required super.matrix});
}

final class EditorControllerPixelToggled extends EditorControllerState {
  final int x;
  final int y;
  const EditorControllerPixelToggled({required this.x, required this.y, required super.matrix});
}

final class EditorControllerMatrixUpdated extends EditorControllerState {
  const EditorControllerMatrixUpdated({required super.matrix});
}
