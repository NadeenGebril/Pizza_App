import 'package:flutter/material.dart';
import 'package:pizza_app/features/product/presentation/view/widget/product_view_app_bar.dart';
import 'package:pizza_app/features/product/presentation/view/widget/product_view_body.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: ProductViewAppBar(),
      ),
      body: ProductViewBody(),
    );
  }
}
