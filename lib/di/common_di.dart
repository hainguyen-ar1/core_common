import 'package:com_common/ulti/dialog_manager.dart';
import 'package:com_common/constant/constant.dart';
import 'package:com_common/core/environment_configuration.dart';
import 'package:com_common/core/auth/auth_manager.dart';
import 'package:com_common/core/common_shared_preferences.dart';
import 'package:com_common/core/store/secure_shared_preferences_impl.dart';
import 'package:com_common/core/store/shared_preferences.dart';
import 'package:com_common/core/store/shared_preferences_impl.dart';
import 'package:com_common/presentation/locale/locale_cubit.dart';
import 'package:com_common/common_setup.dart';
import 'package:com_network/network.dart';
import 'package:get_it/get_it.dart';

void registerDI({Future<dynamic> Function()? refreshToken}) {
  final sl = GetIt.instance;
  sl.registerLazySingleton(() => DialogManager());
  // AuthManager support manage token
  sl.registerSingleton<CommonSharedPreferences>(CommonPreferencesImpl());
  sl.registerSingleton<CommonSharedPreferences>(CommonSecureStoreImpl(),
      instanceName: 'secureStore');
  sl.registerSingleton(AppCommonSharedPreferences(sharedPreferences: sl.get()));
  // Dio client
  final auth = AuthManager(appPrefs: sl.get());
  sl.registerSingleton(auth);
  final configModel = AppConfigModel.instance;
  sl.registerSingleton<Dio>(setupDio(
      auth: auth,
      configModel: configModel,
      appPrefs: sl.get(),
      refreshToken: refreshToken));
  // Services
  final baseUrl = configModel.baseUrl;
  sl.registerSingleton(baseUrl, instanceName: baseUrlName);
  // Repositories

  // UseCases
  //bloc
  sl.registerLazySingleton<LocaleCubit>(
      () => LocaleCubit(sharedPreferences: sl.get()));
}

void setup() {
  final sl = GetIt.instance;
}
