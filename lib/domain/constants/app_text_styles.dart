
import 'package:flutter/material.dart';
import 'package:shopping_app/domain/constants/app_colors.dart';

class FontStyles {
  // static const String fontStyleGoogleSans = 'Open Sans';
  static const String fontStyleGoogleSans = 'PPTelegraf';
  // static const String inter = 'Inter';
  // static const String roboto = 'Roboto';
  static const String fontStyleSortsMillGoudy = 'Sorts Mill Goudy';

  FontStyles._privateConstructor();

  static final FontStyles instance = FontStyles._privateConstructor();

  ///font weight
  FontWeight thin = FontWeight.w100;
  FontWeight light = FontWeight.w300;
  FontWeight regular = FontWeight.w400;
  FontWeight medium = FontWeight.w500;
  FontWeight bold = FontWeight.w700;
  FontWeight black = FontWeight.w900;
  FontWeight semiBold = FontWeight.w600;
  double extendFontSize = 3.0;
  TextStyle get intel_22Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 20, fontWeight: medium);
  }

  TextStyle get intel_28Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 28, fontWeight: bold);
  }

  TextStyle get intel_18Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 18, fontWeight: regular);
  }

  TextStyle get intel_18Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 18, fontWeight: medium);
  }

  TextStyle get intel_19Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 19, fontWeight: medium);
  }

  TextStyle get intel_17Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 17, fontWeight: regular);
  }

  TextStyle get intel_16Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 16, fontWeight: medium);
  }

  TextStyle get intel_9Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 9, fontWeight: medium);
  }

  TextStyle get intel_9Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 9, fontWeight: bold);
  }
  TextStyle get intel_7Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 7, fontWeight: bold);
  }
    TextStyle get intel_8Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 8, fontWeight: bold);
  }

    TextStyle get intel_8Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 8, fontWeight: regular);
  }

  TextStyle get intel_9Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 9, fontWeight: regular);
  }
  TextStyle get intel_6Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 6, fontWeight: bold);
  }

  TextStyle get intel_10Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 10, fontWeight: medium);
  }

  TextStyle get intel_10Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 10, fontWeight: bold);
  }

  TextStyle get intel_10Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 10, fontWeight: regular);
  }

  TextStyle get intel_12plain {
    return TextStyle(fontFamily: fontStyleGoogleSans, fontSize: extendFontSize + 12.0, color: AppColors.textPrimary, fontWeight: FontWeight.w400);
  }

  TextStyle get intel_12Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: regular);
  }

  TextStyle get intel_12Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: medium);
  }  TextStyle get intel_11Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 11, fontWeight: medium);
  }

  TextStyle get intel_13Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: medium);
  }
  TextStyle get intel_13Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: regular);
  }
  TextStyle get intel_13Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: bold);
  }

  TextStyle get intel_12semiBold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: semiBold);
  }

  TextStyle get intel_12Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: bold);
  }

  TextStyle get intel_12Light {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 12, fontWeight: light);
  }

  TextStyle get intel_15Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 15, fontWeight: regular);
  }

  // TextStyle get intel_15bold {
  //   return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 15, fontWeight: bold);
  // }

  TextStyle get intel_14Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: bold);
  }

  TextStyle get intel_16Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 16, fontWeight: regular);
  }

  TextStyle get intel_16Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 16, fontWeight: FontWeight.bold);
  }

  TextStyle get intel_15Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 16, fontWeight: bold);
  }

  TextStyle get intel_15Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 15, fontWeight: medium);
  }

  TextStyle get intel_14Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: regular);
  }  TextStyle get intel_14thin {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: thin);
  }

  TextStyle get intel_14Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: medium);
  }
 TextStyle get intel_14SemiBold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: semiBold);
  }

  TextStyle get intel_14Plain {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: FontWeight.w400);
  }

  TextStyle get intel_18Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 18, fontWeight: FontWeight.bold);
  }

  TextStyle get intel_19Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 19, fontWeight: FontWeight.bold);
  }
  TextStyle get intel_DoneBold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 19, fontWeight: FontWeight.bold);
  }

  TextStyle get intel_20Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 20, fontWeight: regular);
  }

  TextStyle get intel_20Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 20, fontWeight: medium);
  }

  TextStyle get intel_20Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 20, fontWeight: bold);
  }

  TextStyle get roboto_20Regular {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 20, fontWeight: regular);
  }

  TextStyle get intel_25Bold {
    return TextStyle(fontFamily: fontStyleGoogleSans,color: AppColors.textPrimary, fontSize: extendFontSize + 25,  fontWeight: black,);
  }

  TextStyle get intel_35Medium {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 35, fontWeight: medium);
  }
  /// module wise text style
  TextStyle get intel_AppBarTextStyle {
    return TextStyle(fontFamily: fontStyleGoogleSans, color: AppColors.textPrimary, fontSize: extendFontSize + 14, fontWeight: bold);
  }

}
