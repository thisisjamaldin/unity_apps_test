import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unity_apps/bloc/main_bloc.dart';
import 'package:unity_apps/bloc/main_event.dart';
import 'package:unity_apps/bloc/main_state.dart';
import 'package:unity_apps/ui/widget/button.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MainBloc, MainState>(
          builder: (context, state) {
            if (state is MainLoadingState) {
              return Center(child: CircularProgressIndicator(color: Colors.blueAccent,));
            } else if (state is MainSuccessState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(state.image, width: 300),
                  Button(
                    onPressed: () {
                      context.read<MainBloc>().add(MainGenerateEvent());
                    },
                    text: 'Try another',
                  ),
                  Button(onPressed: () => context.go('/'), text: 'New prompt'),
                ],
              );
            } else {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info, color: Colors.red),
                      Text('Error'),
                    ],
                  ),
                  Button(
                    onPressed: () {
                      context.read<MainBloc>().add(MainGenerateEvent());
                    },
                    text: 'Retry',
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
