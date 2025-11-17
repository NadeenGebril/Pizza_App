import 'package:flutter/material.dart';
import 'package:pizza_app/core/constants/colors.dart';
import 'package:pizza_app/core/utils/styles.dart';

class LargeButton extends StatelessWidget {
  const LargeButton({super.key, required this.ontap, required this.active});
  final VoidCallback ontap;
  final bool active;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: 48,
      child: IconButton(
        onPressed: () {
          ontap();
        },
        icon: Text(
          'L',
          style: active ? Styles.semiBoldWhite18 : Styles.semiBoldBlack18,
        ),
        style: ButtonStyle(
          shape: WidgetStateProperty.all(CircleBorder()),
          shadowColor: WidgetStatePropertyAll(
            const Color.fromARGB(207, 0, 0, 0),
          ),
          elevation: WidgetStatePropertyAll(4),
          backgroundColor: WidgetStatePropertyAll(
            active ? Color(kactiveColor) : Color(kpraimaryColor),
          ),
        ),
      ),
    );
  }
}
