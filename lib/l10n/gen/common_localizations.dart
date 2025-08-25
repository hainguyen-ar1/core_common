import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'common_localizations_en.dart' deferred as common_localizations_en;
import 'common_localizations_vi.dart' deferred as common_localizations_vi;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CommonLocalizations
/// returned by `CommonLocalizations.of(context)`.
///
/// Applications need to include `CommonLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/common_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CommonLocalizations.localizationsDelegates,
///   supportedLocales: CommonLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the CommonLocalizations.supportedLocales
/// property.
abstract class CommonLocalizations {
  CommonLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CommonLocalizations? of(BuildContext context) {
    return Localizations.of<CommonLocalizations>(context, CommonLocalizations);
  }

  static const LocalizationsDelegate<CommonLocalizations> delegate = _CommonLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi')
  ];

  /// No description provided for @errorMsgConnection.
  ///
  /// In en, this message translates to:
  /// **'The connection Wifi/3G/GPRS was error, please check again'**
  String get errorMsgConnection;

  /// No description provided for @errorMsg400.
  ///
  /// In en, this message translates to:
  /// **'The request is invalid'**
  String get errorMsg400;

  /// No description provided for @errorMsg401.
  ///
  /// In en, this message translates to:
  /// **'The request requires user authentication'**
  String get errorMsg401;

  /// No description provided for @errorMsg403.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to access this resource'**
  String get errorMsg403;

  /// No description provided for @errorMsg404.
  ///
  /// In en, this message translates to:
  /// **'The server has not found anything matching the request'**
  String get errorMsg404;

  /// No description provided for @errorMsg500.
  ///
  /// In en, this message translates to:
  /// **'The server encountered an unexpected condition'**
  String get errorMsg500;

  /// No description provided for @errorMsg503.
  ///
  /// In en, this message translates to:
  /// **'Sorry for the inconvenience but we’re performing some maintenance at the moment. Please come back later!'**
  String get errorMsg503;

  /// No description provided for @errorMsg503Title.
  ///
  /// In en, this message translates to:
  /// **'We will back soon!'**
  String get errorMsg503Title;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Oops'**
  String get errorTitle;

  /// No description provided for @errorButton.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get errorButton;

  /// No description provided for @understand.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get understand;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred!. Please try again later!.'**
  String get serverError;
}

class _CommonLocalizationsDelegate extends LocalizationsDelegate<CommonLocalizations> {
  const _CommonLocalizationsDelegate();

  @override
  Future<CommonLocalizations> load(Locale locale) {
    return lookupCommonLocalizations(locale);
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_CommonLocalizationsDelegate old) => false;
}

Future<CommonLocalizations> lookupCommonLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return common_localizations_en.loadLibrary().then((dynamic _) => common_localizations_en.CommonLocalizationsEn());
    case 'vi': return common_localizations_vi.loadLibrary().then((dynamic _) => common_localizations_vi.CommonLocalizationsVi());
  }

  throw FlutterError(
    'CommonLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
