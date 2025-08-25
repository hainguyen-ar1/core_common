import 'package:com_uikit/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:com_uikit/theme.dart';

final Color normalBorder = lightGrey;
final Color errorBorder = redBorder;

enum TitleTextStyle { information, warning, error, success }

extension AppTextStyleExtension on TitleTextStyle {
  Color get color {
    switch (this) {
      case TitleTextStyle.information:
        return infoColor;
      case TitleTextStyle.warning:
        return warningColor;
      case TitleTextStyle.error:
        return errorColor;
      case TitleTextStyle.success:
        return successColor;
    }
  }
}

InputDecoration buildInputDecorationStyle(String hintText, bool isDisable) {
  return InputDecoration(
    hintText: hintText,
    border: InputBorder.none,
    isDense: true,
    contentPadding: EdgeInsets.only(top: 6.h),
    hintStyle: ThemeProvider.instance.textStyleMed12
        .copyWith(color: isDisable ? disableGrey : darkGrey),
  );
}

Color? buildImageColor(bool isDisable) => isDisable ? disableGrey : null;

TextStyle buildTitleStyle(bool isDisable) =>
    ThemeProvider.instance.textStyleBold14
        .copyWith(color: isDisable ? disableGrey : blackTitle);

TextStyle buildSubTitleStyle(bool isDisable) =>
    ThemeProvider.instance.textStyleMed14.copyWith(
        color: isDisable ? disableGrey : darkGrey, fontStyle: FontStyle.normal);

TextStyle buildTextInputStyle(bool isDisable) =>
    ThemeProvider.instance.textStyleMed14.copyWith(
        color: isDisable ? disableGrey : blackTitle,
        overflow: TextOverflow.ellipsis);

Widget showErrorText(bool isValidate, String error) {
  return (!isValidate)
      ? Text(
          error,
          style:
              ThemeProvider.instance.textStyleMed14.copyWith(color: redBorder),
        )
      : const SizedBox();
}

BoxDecoration buildBoxDecoration(bool isValidate) {
  return BoxDecoration(
      borderRadius: BorderRadius.circular(16.r),
      color: white,
      border: buildBorder(isValidate));
}

Border buildBorder(bool isValidate) {
  return Border.all(color: isValidate ? normalBorder : errorBorder, width: 1.w);
}

OutlinedBorder? buildBorderCheckBox() {
  return RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r));
}

TextStyle buildTitlePopupStyle(
        {TitleTextStyle style = TitleTextStyle.information}) =>
    ThemeProvider.instance.textStyleBold18.copyWith(color: style.color);

TextStyle buildSubTitlePopupStyle() =>
    ThemeProvider.instance.textStyleMed12.copyWith(color: blackTitle);
