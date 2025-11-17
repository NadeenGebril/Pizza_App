import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/constants/dimentions.dart';

class LoadingViewBody extends StatelessWidget {
  const LoadingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(children: []),
        Positioned(
          top: -450,
          left:
              Dimensions.screenWidth(context) / 2 -
              (Dimensions.screenHeight(context) / 2),
          child: Hero(
            tag: 'splach',
            child: SizedBox(
              height: Dimensions.screenHeight(context),

              child: AspectRatio(
                aspectRatio: 1 / 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(ksecoundryColor),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
