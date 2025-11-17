import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/constants/dimentions.dart';
import 'package:pizza_app/core/utils/assets.dart';
import 'package:pizza_app/features/product/presentation/view/product_view.dart';

class SplachViewBody extends StatefulWidget {
  const SplachViewBody({super.key});

  @override
  State<SplachViewBody> createState() => _SplachViewBodyState();
}

class _SplachViewBodyState extends State<SplachViewBody> {
  int index = 0;
  Timer? timer;
  bool animationDone = false;

  final List<String> slices = [
    AssetsData.pizza1,
    AssetsData.pizza2,
    AssetsData.pizza3,
    AssetsData.pizza4,
    AssetsData.pizza5,
    AssetsData.pizza6,
    AssetsData.pizza7,
    AssetsData.pizza8,
  ];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(milliseconds: 600), (t) {
      setState(() {
        if (index < slices.length - 1) {
          index++;
        } else {
          timer?.cancel();
          animationDone = true;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductView()),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: animationDone
          ? Hero(
              tag: 'splach',
              child: Container(
                height: Dimensions.screenHeight(context),
                width: Dimensions.screenWidth(context),
                color: Color(ksecoundryColor),
              ),
            )
          : Center(
              child: Stack(
                alignment: Alignment.center,
                children: List.generate(
                  slices.length,
                  (i) => AnimatedOpacity(
                    opacity: i == index ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: AspectRatio(
                        aspectRatio: 1 / 1,
                        child: Image.asset(slices[i], fit: BoxFit.contain),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
