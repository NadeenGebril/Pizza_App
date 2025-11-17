import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/constants/dimentions.dart';
import 'package:pizza_app/core/utils/assets.dart';
import 'package:pizza_app/core/utils/styles.dart';
import 'package:pizza_app/features/loading/presentation/view/loading_view.dart';
import 'package:pizza_app/features/product/presentation/view/product_zoom_view.dart';
import 'package:pizza_app/features/product/presentation/view/widget/add_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/counter_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/large_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/meduim_button.dart';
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

class PizzaCarousel extends StatefulWidget {
  const PizzaCarousel({
    super.key,
    required this.avarageSizeOfcurrentItem,
    required this.avarageSizeOfItems,
  });
  final double avarageSizeOfcurrentItem;
  final double avarageSizeOfItems;
  @override
  State<PizzaCarousel> createState() => _PizzaCarouselState();
}

class _PizzaCarouselState extends State<PizzaCarousel> {
  final List<String> pizza = [
    AssetsData.pizzaOpition1,
    AssetsData.pizzaOpition2,
    AssetsData.pizzaOpition3,
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: pizza.length,
      itemBuilder: (context, index, realIndex) {
        double scale = index == _currentIndex
            ? widget.avarageSizeOfcurrentItem
            : widget.avarageSizeOfItems;

        return Transform.scale(
          scale: scale,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(pizza[index]),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Center(
                child: RotatedBox(
                  quarterTurns: -3,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          opaque: false,
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  ProductZoomWidget(
                                    pizaa: pizza[index].toString(),
                                  ),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  ),
                                );
                              },
                          transitionDuration: const Duration(milliseconds: 100),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.search_rounded,
                      size: 50,
                      color: Color(kpraimaryColor),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      options: CarouselOptions(
        enableInfiniteScroll: false,
        height: 400,
        aspectRatio: 1 / 1,
        viewportFraction: 0.5,
        enlargeCenterPage: false,
        onPageChanged: (index, reason) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class PriceInfoRow extends StatefulWidget {
  const PriceInfoRow({super.key});

  @override
  State<PriceInfoRow> createState() => _PriceInfoRowState();
}

class _PriceInfoRowState extends State<PriceInfoRow> {
  int amount = 1;
  double totalPrice = 17.99;

  void add() {
    setState(() {
      amount++;
      countTotalPrice();
    });
  }

  void remove() {
    setState(() {
      if (amount > 1) amount--;
      countTotalPrice();
    });
  }

  void countTotalPrice() {
    setState(() {
      totalPrice = 17.99 * amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        CounterButton(add: add, amount: amount, remove: remove),
        Padding(
          padding: const EdgeInsets.all(10),
          child: SizedBox(
            width: Dimensions.screenWidth(context) / 6,
            child: Text(
              '\$$totalPrice',
              style: Styles.extraBoldBlack24,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ),
        AddButton(),
      ],
    );
  }
}
