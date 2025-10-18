import 'dart:async';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_bank/src/common/constants/app_constants.dart';
import 'package:ai_bank/src/config/database/preferences/app_config_manager.dart';
import 'package:ai_bank/src/config/network/dio_module.dart';
import 'package:ai_bank/src/features/initialization/models/initialization_progress.dart';

/// A function which represents a single initialization step.
typedef StepAction = FutureOr<void>? Function(InitializationProgress progress);

/// The initialization steps, which are executed in the order they are defined.
///
/// The `Dependencies` object is passed to each step, which allows the step to
/// set the dependency, and the next step to use it.
mixin InitializationSteps {
  /// The initialization steps,
  /// which are executed in the order they are defined.
  final initializationSteps = <String, StepAction>{
    'Device Info': (progress) async {
      final deviceInfo = DeviceInfoPlugin();
      progress.dependencies.deviceInfo = deviceInfo;
    },
    'Shared Preferences': (progress) async {
      final sharedPreferences = await SharedPreferences.getInstance();
      progress.dependencies.sharedPreferences = sharedPreferences;
    },
    'App Configs': (progress) async {
      final appPreferences = progress.dependencies.sharedPreferences;
      AppConfigManager.initialize(appPreferences);
    },
    'Rest Client': (progress) async {
      progress.dependencies.dio = await DioModule.configureDio(
        baseUrl: AppConstants.baseUrl,
        deviceInfo: progress.dependencies.deviceInfo,
      );
    },
    // 'Auth resources': (progress) async {
    //   final dio = progress.dependencies.dio;
    //   final AuthApi authApi = ProdAuthApi(dio);

    //   final IAuthRepository authRepository = AuthRepository(
    //     client: authApi,
    //   );

    //   progress.repositories.authRepository = authRepository;
    // },
  };
}
