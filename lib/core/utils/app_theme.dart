import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  //textTheme: GoogleFonts.poppinsTextTheme(),
);


ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  // textTheme: GoogleFonts.poppinsTextTheme(
  //   ThemeData(brightness: Brightness.dark).textTheme,
  // ),
  fontFamily: GoogleFonts.poppins().fontFamily,
);