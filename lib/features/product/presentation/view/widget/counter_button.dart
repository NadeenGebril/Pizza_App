import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/constants/dimentions.dart';
import 'package:pizza_app/core/utils/styles.dart';

class CounterButton extends StatelessWidget {
  final int amount;
  final VoidCallback add;
  final VoidCallback remove;
  const CounterButton({
    super.key,
    required this.add,
    required this.amount,
    required this.remove,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Dimensions.screenWidth(context) / 2.6,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: Dimensions.screenWidth(context) / 2.6,
                height: 60,
                decoration: BoxDecoration(
                  color: Color(ksecoundryColor),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    amount.toString(),
                    style: Styles.extraBoldBlack24,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 60,
                width: 60,
                child: IconButton(
                  onPressed: () {
                    remove();
                  },
                  icon: Icon(
                    Icons.minimize,
                    size: 30,
                    color: Color(kactiveColor),
                  ),
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.only(bottom: 15),
                    ),
                    shape: WidgetStateProperty.all(CircleBorder()),
                    shadowColor: WidgetStatePropertyAll(
                      const Color.fromARGB(207, 0, 0, 0),
                    ),
                    elevation: WidgetStatePropertyAll(4),
                    backgroundColor: WidgetStatePropertyAll(
                      Color(kpraimaryColor),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 60,
                width: 60,
                child: IconButton(
                  onPressed: () {
                    add();
                  },
                  icon: Icon(Icons.add, size: 30, color: Color(kactiveColor)),
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all(CircleBorder()),
                    shadowColor: WidgetStatePropertyAll(
                      const Color.fromARGB(207, 0, 0, 0),
                    ),
                    elevation: WidgetStatePropertyAll(4),
                    backgroundColor: WidgetStatePropertyAll(
                      Color(kpraimaryColor),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
