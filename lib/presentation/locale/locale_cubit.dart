import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:com_common/core/common_shared_preferences.dart';
import 'package:com_common/l10n/l10n.dart';
import 'package:com_common/presentation/locale/locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  Locale? appLocale;
  AppCommonSharedPreferences? sharedPreferences;
  late bool isVietnamese = appLocale?.languageCode == 'vi';

  LocaleCubit({this.appLocale = const Locale('vi'), this.sharedPreferences})
      : super(const LocaleState.initial());

  void setLocale(Locale locale) {
    emit(const LocaleState.loading());

    if (!L10n.all.contains(locale)) return;
    appLocale = locale;
    log('CHANGE LOCALE: ${appLocale.toString()}');
    isVietnamese = appLocale?.languageCode == 'vi';
    sharedPreferences?.setLocale(appLocale?.languageCode ?? 'vi');
    emit(const LocaleState.success());
  }

  void clearLocale() {
    emit(const LocaleState.loading());
    appLocale = null;
    emit(const LocaleState.success());
  }
}
