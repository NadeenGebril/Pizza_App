import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/dimentions.dart';
import 'package:pizza_app/core/utils/styles.dart';
import 'package:pizza_app/features/loading/presentation/view/loading_view.dart';
import 'package:pizza_app/features/product/presentation/view/widget/large_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/meduim_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/pizza_carousel.dart';
import 'package:pizza_app/features/product/presentation/view/widget/price_info_row.dart';
import 'package:pizza_app/features/product/presentation/view/widget/small_button.dart';

class ProductViewBody extends StatefulWidget {
  const ProductViewBody({super.key});

  @override
  State<ProductViewBody> createState() => _ProductViewBodyState();
}

class _ProductViewBodyState extends State<ProductViewBody> {
  double avarageSizeOfcurrentItem = 1.25;
  double avarageSizeOfItems = 0.50;
  bool activeL = false;
  bool activeS = false;
  bool activeM = false;
  void smallSized() {
    setState(() {
      avarageSizeOfcurrentItem = 1;
      activeS = true;
      activeM = false;
      activeL = false;
    });
  }

  void mediumSized() {
    setState(() {
      avarageSizeOfcurrentItem = 1.25;
      activeS = false;
      activeM = true;
      activeL = false;
    });
  }

  void largeSized() {
    setState(() {
      avarageSizeOfcurrentItem = 1.5;
      activeS = false;
      activeM = false;
      activeL = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        LoadingView(),
        Positioned(
          top: 40,
          width: Dimensions.screenWidth(context),
          child: SizedBox(
            width: Dimensions.screenWidth(context),
            child: PizzaCarousel(
              avarageSizeOfItems: avarageSizeOfItems,
              avarageSizeOfcurrentItem: avarageSizeOfcurrentItem,
            ),
          ),
        ),
        Positioned(
          bottom: Dimensions.screenHeight(context) / 3.1,
          width: Dimensions.screenWidth(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MeduimButton(ontap: () => mediumSized(), active: activeM),
            ],
          ),
        ),
        Positioned(
          bottom: Dimensions.screenHeight(context) / 3,
          right: Dimensions.screenHeight(context) / 3,
          child: SmallButton(ontap: () => smallSized(), active: activeS),
        ),
        Positioned(
          bottom: Dimensions.screenHeight(context) / 3,
          left: Dimensions.screenHeight(context) / 3,
          child: LargeButton(ontap: () => largeSized(), active: activeL),
        ),

        Positioned(
          top: Dimensions.screenHeight(context) / 1.7,
          width: Dimensions.screenWidth(context),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 46),
                child: SizedBox(
                  height: Dimensions.screenHeight(context) / 8,
                  width: Dimensions.screenWidth(context),
                  child: Text(
                    'The combination of perfectly melted mozzarella cheese, tangy tomato sauce, and a crispy yet chewy crust creates a harmonious balance that leaves you wanting more.',
                    style: Styles.black14.copyWith(fontSize: 15),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 30,
                ),
                child: PriceInfoRow(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
