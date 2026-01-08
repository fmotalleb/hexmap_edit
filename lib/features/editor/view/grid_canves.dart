import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexmap_edit/features/editor/cubit/editor_controller_cubit.dart';

class GridCanvas extends StatelessWidget {
  const GridCanvas({super.key, required this.state});

  final EditorControllerState state;

  @override
  Widget build(BuildContext context) {
    final int xCount = state.width();
    final int yCount = state.height();

    if (xCount == 0 || yCount == 0) {
      return const SizedBox.shrink();
    }

    return AspectRatio(
      aspectRatio: xCount / yCount,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return GestureDetector(
            onTapDown: (details) {
              final RenderBox box = context.findRenderObject() as RenderBox;
              final Offset localPos = box.globalToLocal(details.globalPosition);

              final double cellWidth = constraints.maxWidth / xCount;
              final double cellHeight = constraints.maxHeight / yCount;

              final int x = (localPos.dx ~/ cellWidth).clamp(0, xCount - 1);
              final int y = (localPos.dy ~/ cellHeight).clamp(0, yCount - 1);

              context.read<EditorControllerCubit>().togglePixel(x, y);
            },
            child: BlocBuilder<EditorControllerCubit, EditorControllerState>(
              builder: (context, state) {
                return CustomPaint(painter: GridPainter(state.matrix), size: Size.infinite);
              },
            ),
          );
        },
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  GridPainter(this.matrix);

  final List<List<bool>> matrix;

  @override
  void paint(Canvas canvas, Size size) {
    final int xCount = matrix.length;
    final int yCount = matrix[0].length;

    final double cellWidth = size.width / xCount;
    final double cellHeight = size.height / yCount;

    final Paint onPaint = Paint()..color = const Color(0xFF000000);
    final Paint offPaint = Paint()..color = const Color(0xFFFFFFFF);

    for (int x = 0; x < xCount; x++) {
      for (int y = 0; y < yCount; y++) {
        final paint = matrix[x][y] ? onPaint : offPaint;
        final rect = Rect.fromLTWH(x * cellWidth, y * cellHeight, cellWidth, cellHeight);
        canvas.drawRect(rect, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) {
    return oldDelegate.matrix != matrix;
  }
}
