import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/dimentions.dart';
import 'package:pizza_app/core/utils/styles.dart';
import 'package:pizza_app/features/product/presentation/view/widget/add_button.dart';
import 'package:pizza_app/features/product/presentation/view/widget/counter_button.dart';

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
              style: Styles.semiBoldBlack18,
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
