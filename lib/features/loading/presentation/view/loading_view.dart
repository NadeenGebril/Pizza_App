import 'package:flutter/material.dart';
import 'package:pizza_app/features/loading/presentation/view/widget/loading_view_body.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: LoadingViewBody());
  }
}
