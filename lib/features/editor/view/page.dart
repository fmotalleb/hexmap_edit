import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexmap_edit/features/editor/cubit/editor_controller_cubit.dart';
import 'package:hexmap_edit/features/editor/view/grid_editor.dart';
import 'package:hexmap_edit/features/editor/view/hex_editor.dart';

class EditorPage extends StatelessWidget {
  const EditorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => EditorControllerCubit(),
        child: ListView(shrinkWrap: true, children: [GridEditor(), HexEditor()]),
      ),
    );
  }
}
