import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexmap_edit/features/editor/cubit/editor_controller_cubit.dart';
import 'package:hexmap_edit/features/editor/view/grid_canves.dart';

class GridEditor extends StatelessWidget {
  const GridEditor({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditorControllerCubit, EditorControllerState>(
      buildWhen: (previous, current) => current is EditorControllerSizeChanged,
      builder: (context, state) {
        final size = MediaQuery.sizeOf(context);
        return Column(
          children: [
            SizedBox(
              width: size.width * 0.8,
              child: GridCanvas(state: state),
            ),
          ],
        );
      },
    );
  }
}
