import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pizza_app/core/constants/colors.dart';

abstract class Styles {
  static final semiBoldBlack24 = GoogleFonts.figtree(
    color: Color(kactiveColor),
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  static final semiBoldBlack18 = GoogleFonts.figtree(
    color: Color(kactiveColor),
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static final black14 = GoogleFonts.figtree(
    color: Color(kactiveColor),
    fontSize: 14,
  );
  static final extraBoldBlack24 = GoogleFonts.figtree(
    color: Color(kactiveColor),
    fontSize: 24,
    fontWeight: FontWeight.w800,
  );
  static final black70_10 = GoogleFonts.figtree(
    color: Color(ktextColor),
    fontSize: 10,
  );
  static final black10 = GoogleFonts.figtree(
    color: Color(kactiveColor),
    fontSize: 10,
  );
  static final semiBoldWhite18 = GoogleFonts.figtree(
    color: Color(kpraimaryColor),
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static final extraBoldBWhite24 = GoogleFonts.figtree(
    color: Color(kpraimaryColor),
    fontSize: 24,
    fontWeight: FontWeight.w800,
  );
}
