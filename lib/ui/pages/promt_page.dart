import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unity_apps/bloc/main_bloc.dart';
import 'package:unity_apps/bloc/main_event.dart';
import 'package:unity_apps/ui/widget/button.dart';
import 'package:unity_apps/ui/widget/text_field.dart';

class PromtPage extends StatefulWidget {
  const PromtPage({super.key});

  @override
  State<PromtPage> createState() => _PromtPageState();
}

class _PromtPageState extends State<PromtPage> {
  TextEditingController promtController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MTextField(controller: promtController, hint: 'Describe what you want to see…'),
            Button(
              onPressed: () {
                if (promtController.text.isEmpty) return;
                context.read<MainBloc>().add(MainGenerateEvent());
                FocusScope.of(context).unfocus();
                context.go('/result');
              },
              text: 'Generate',
            ),
          ],
        ),
      ),
    );
  }
}
