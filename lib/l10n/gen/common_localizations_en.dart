import 'common_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommonLocalizationsEn extends CommonLocalizations {
  CommonLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get errorMsgConnection => 'The connection Wifi/3G/GPRS was error, please check again';

  @override
  String get errorMsg400 => 'The request is invalid';

  @override
  String get errorMsg401 => 'The request requires user authentication';

  @override
  String get errorMsg403 => 'You don\'t have permission to access this resource';

  @override
  String get errorMsg404 => 'The server has not found anything matching the request';

  @override
  String get errorMsg500 => 'The server encountered an unexpected condition';

  @override
  String get errorMsg503 => 'Sorry for the inconvenience but we’re performing some maintenance at the moment. Please come back later!';

  @override
  String get errorMsg503Title => 'We will back soon!';

  @override
  String get errorTitle => 'Oops';

  @override
  String get errorButton => 'OK';

  @override
  String get understand => 'Agree';

  @override
  String get serverError => 'An error occurred!. Please try again later!.';
}
