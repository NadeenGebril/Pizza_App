import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/utils/styles.dart';

class ProductViewAppBar extends StatelessWidget {
  const ProductViewAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24),
      child: AppBar(
        backgroundColor: Color(ksecoundryColor),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_rounded,
            color: Color(kactiveColor),
            size: 24,
          ),
          style: ButtonStyle(
            shadowColor: WidgetStatePropertyAll(
              const Color.fromARGB(207, 0, 0, 0),
            ),
            elevation: WidgetStatePropertyAll(4),
            backgroundColor: WidgetStatePropertyAll(Color(kpraimaryColor)),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.favorite_border_outlined,
              color: Color(kactiveColor),
              size: 24,
            ),
            style: ButtonStyle(
              shadowColor: WidgetStatePropertyAll(
                const Color.fromARGB(207, 0, 0, 0),
              ),
              elevation: WidgetStatePropertyAll(4),
              backgroundColor: WidgetStatePropertyAll(Color(kpraimaryColor)),
            ),
          ),
        ],
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('pizzas', style: Styles.black70_10),
            Text('Pepperoni Blast', style: Styles.semiBoldBlack24),
          ],
        ),
      ),
    );
  }
}
