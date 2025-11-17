import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/utils/styles.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 100,
      child: ElevatedButton(
        onPressed: () {},
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(kAccentColor)),
        ),
        child: Text('Add', style: Styles.extraBoldBWhite24),
      ),
    );
  }
}
