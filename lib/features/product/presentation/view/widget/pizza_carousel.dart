import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/utils/assets.dart';
import 'package:pizza_app/features/product/presentation/view/product_zoom_view.dart';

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
