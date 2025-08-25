import 'dart:async';
import 'package:com_common/constant/constant.dart';
import 'package:com_uikit/uikit.dart';
import 'package:com_uikit/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:com_uikit/gen/assets.gen.dart';
import 'package:com_common/l10n/gen/common_localizations.dart';
import 'package:com_network/network.dart';
import 'package:com_common/constant/style_input.dart';
import 'package:com_uikit/popup/custom_popup.dart';

class DialogManager {
  Future? showDialogWithOption(
      BuildContext context, DialogOption? dialogOption) {
    final option = dialogOption ?? DialogOption();
    final title = option.title;
    final titleStyle = option.titleStyle;
    final description = option.message;
    final buttonTitle = option.buttonTitle;
    final buttonIconData = option.buttonIconData;
    final buttonSubTitle = option.buttonSubTitle;
    final barrierDismissible = option.barrierDismissible;
    final barrierColor = option.getBarrierColor();
    final useRootNavigator = option.useRootNavigator;
    final reversedBtn = option.resersedButton;

    return showDialog(
        context: context,
        barrierDismissible: barrierDismissible,
        barrierColor: barrierColor,
        useRootNavigator: useRootNavigator,
        builder: (dialogContext) {
          final buttons = <Widget>[];
          if (buttonTitle != null) {
            buttons.add(_buildOKButton(dialogContext, buttonTitle, option));
            if (buttonSubTitle != null) {
              buttons.add(
                  _buildCancelButton(dialogContext, buttonSubTitle, option));
            }

            if (buttonIconData != null) {
              buttons
                  .add(_buildIconButton(dialogContext, buttonIconData, option));
            }
          }

          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16.r))),
            child: CustomPopup(
              title: title,
              titleStyle: buildTitlePopupStyle(style: titleStyle),
              subTitleStyle: buildSubTitlePopupStyle(),
              subTitle: description,
              imagePath: option.imagePath,
              networkImage: option.networkImage,
              padding: option.contentPadding,
              lottieFile: option.lottieFile,
              iconSize: option.iconSize,
              packageName: option.packageName,
              buttons: reversedBtn ? buttons.reversed.toList() : buttons,
            ),
          );
        });
  }

  Widget _buildOKButton(
      BuildContext context, String buttonTitle, DialogOption option) {
    return CustomButton(
      key: const Key('btnOk'),
      colorBackground: option.isLinkButton
          ? Colors.transparent
          : ThemeProvider.instance.primaryColor,
      cornerRadius: option.buttonRadius,
      text: buttonTitle,
      height: 50,
      titleStyle: ThemeProvider.instance.textStyleMed14.copyWith(
          color:
              option.isLinkButton ? ThemeProvider.instance.primaryColor : white,
          decoration: option.isLinkButton
              ? TextDecoration.underline
              : TextDecoration.none),
      onPressed: () {
        debugPrint("EEEEEE: ${(option.exception is UnauthorizedException)}");
        if (option.exception is UnauthorizedException) {
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/signin', (route) => false);
        } else {
          Navigator.pop(context, option);
        }
      },
    );
  }

  Widget _buildCancelButton(
      BuildContext context, String buttonTitle, DialogOption option) {
    return CustomButton(
      key: const Key('btnCancel'),
      colorBackground: ThemeProvider.instance.secondaryColor,
      cornerRadius: option.buttonRadius,
      text: buttonTitle,
      height: 50,
      titleStyle: ThemeProvider.instance.textStyleMed14.copyWith(color: white),
      onPressed: () {
        Navigator.pop(context);
      },
    );
  }

  Widget _buildIconButton(
      BuildContext context, IconData iconData, DialogOption option) {
    // return CustomButton(
    //   key: const Key('btnIcon'),
    //   colorBackground: ThemeProvider.instance.primaryColor,
    //   cornerRadius: kBigInputBorderRadius,
    //   text: '',
    //   icon: iconData,
    //   packageName: option.packageName,
    //   height: 50,
    //   titleStyle: ThemeProvider.instance.textStyleMed14.copyWith(color: white),
    //   onPressed: () {
    //     if (option.exception is UnauthorizedException) {
    //       Navigator.of(context)
    //           .pushNamedAndRemoveUntil('/signin', (route) => false);
    //     } else {
    //       Navigator.pop(context, option);
    //     }
    //   },
    // );

    return SizedBox(
      width: 60,
      child: IconButton(
        key: const Key('btnIcon'),
        icon: Icon(iconData),
        onPressed: () {
          if (option.exception is UnauthorizedException) {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/signin', (route) => false);
          } else {
            Navigator.pop(context, option);
          }
        },
      ),
    );
  }

  Future? showErrorDialog(BuildContext context, Exception exception,
      {bool handleUnAuthorized = true}) async {
    final dialogErrorOption =
        DialogErrorOptions.getDialogErrorOption(context, exception);
    dialogErrorOption.exception = exception;
    return showDialogWithOption(context, (dialogErrorOption));
  }

  Future<void>? defaultButtonAction(BuildContext context, Exception exception) {
    return null;
  }
}

class DialogErrorOptions {
  static DialogOption baseOptions(BuildContext context) => DialogOption(
        title: CommonLocalizations.of(context)!.errorTitle,
        message: CommonLocalizations.of(context)!.serverError,
        titleStyle: TitleTextStyle.error,
        buttonTitle: CommonLocalizations.of(context)!.errorButton,
        // imagePath: Assets.icons.icError,
        lottieFile: Assets.lotties.lottieError,
        packageName: uiKitPackageName,
      );

  static DialogOption badRequestException(BuildContext context) =>
      baseOptions(context)
        ..message = CommonLocalizations.of(context)!.errorMsg400
        ..titleStyle = TitleTextStyle.error;

  static DialogOption unAuthorizedException(BuildContext context) =>
      baseOptions(context)
        ..message = CommonLocalizations.of(context)!.errorMsg401
        ..titleStyle = TitleTextStyle.error;

  static DialogOption serverUnderMaintainException(BuildContext context) =>
      baseOptions(context)
        ..title = CommonLocalizations.of(context)!.errorMsg503Title
        ..titleStyle = TitleTextStyle.error
        ..message = CommonLocalizations.of(context)!.errorMsg503
        ..buttonTitle = CommonLocalizations.of(context)!.understand;

  static DialogOption noInternetException(BuildContext context) =>
      baseOptions(context)
        ..message = CommonLocalizations.of(context)!.errorMsgConnection
        ..titleStyle = TitleTextStyle.error
        ..buttonTitle = CommonLocalizations.of(context)!.understand;

  static DialogOption customException(
          BuildContext context, CustomErrorException exception) =>
      baseOptions(context)
        ..message = exception.errorMessage
        ..titleStyle = TitleTextStyle.error;

  static DialogOption getDialogErrorOption(
      BuildContext context, Exception exception) {
    if (exception is BadRequestException) {
      return customException(
          context, CustomErrorException(exception.message ?? ''));
    } else if (exception is UnauthorizedException) {
      return unAuthorizedException(context);
    } else if (exception is ServerUnderMaintainErrorException) {
      return serverUnderMaintainException(context);
    } else if (exception is NoInternetConnectionException ||
        exception is DeadlineExceededException) {
      return noInternetException(context);
    } else if (exception is CustomErrorException) {
      return customException(context, exception);
    } else {
      return baseOptions(context);
    }
  }

  static DioError fakeDioError() {
    final fakeRqOptions = RequestOptions(path: '');
    final fakeResponse =
        Response(statusCode: 503, requestOptions: fakeRqOptions);
    return DioError(requestOptions: fakeRqOptions, response: fakeResponse);
  }

  static Future<DioError> extractDioError(Exception e) async {
    final fakerError = fakeDioError();

    if (e is DioError && e.response != null) {
      if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
        return UnauthorizedException(e);
      } else if (e.response?.statusCode == 503) {
        return ServerUnderMaintainErrorException(e);
      } else {
        return OtherException(e);
      }
    } else {
      if (e is DeadlineExceededException) {
        return e;
      }
      bool hasInternet =
          await ConnectivityUtil.getInstance().hasInternetInternetConnection();
      if (!hasInternet) {
        return NoInternetConnectionException(fakerError);
      } else {
        return OtherException(fakerError);
      }
    }
  }
}

class DialogOption {
  String title;
  TitleTextStyle titleStyle;
  String message;
  String? buttonTitle;
  String? buttonSubTitle;
  IconData? buttonIconData;
  bool barrierDismissible;
  String? barrierColor;
  bool useRootNavigator;
  String? imagePath;
  UIKITImageResource? networkImage;
  EdgeInsets contentPadding;
  String? lottieFile;
  Size? iconSize;
  String? packageName;
  Exception? exception;
  bool resersedButton;
  bool isLinkButton;
  double? buttonRadius;

  DialogOption(
      {this.title = '',
      this.titleStyle = TitleTextStyle.information,
      this.message = '',
      this.buttonTitle,
      this.buttonSubTitle,
      this.buttonIconData,
      this.barrierDismissible = true,
      this.barrierColor,
      this.useRootNavigator = false,
      this.imagePath,
      this.networkImage,
      this.contentPadding =
          const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      this.lottieFile,
      this.iconSize,
      this.packageName,
      this.exception,
      this.resersedButton = false,
      this.isLinkButton = false,
      this.buttonRadius = kBigInputBorderRadius});

  Color? getBarrierColor() {
    return barrierColor == null
        ? Colors.black54
        : HexColor.fromHex(barrierColor!);
  }
}

class CustomErrorException implements Exception {
  final String message;

  CustomErrorException(this.message);

  String get errorMessage {
    return message;
  }
}
