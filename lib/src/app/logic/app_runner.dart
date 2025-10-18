import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_bank/bootstrap.dart';
import 'package:ai_bank/src/app/presentation/widgets/app.dart';
import 'package:ai_bank/src/features/initialization/logic/initialization_processor.dart';
import 'package:ai_bank/src/features/initialization/logic/initialization_steps.dart';
import 'package:ai_bank/src/features/initialization/models/initialization_hook.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';

// A class which is responsible for initialization and running the app.
final class AppRunner with InitializationSteps, InitializationProcessor {
  /// Start the initialization and in case of success run application
  Future<void> initializeAndRun(InitializationHook hook) async {
    final binding = WidgetsFlutterBinding.ensureInitialized()
      ..deferFirstFrame();

    // Set preferred screen orientations
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // // Preserve splash screen
    // FlutterNativeSplash.preserve(widgetsBinding: binding);

    // Setup bloc observer and transformer
    Bloc.observer = TalkerBlocObserver(
      talker: talker,
      settings: const TalkerBlocLoggerSettings(printStateFullData: false),
    );

    try {
      final result = await processInitialization(
        steps: initializationSteps,
        hook: hook,
      );

      final app = App(result: result);

      runApp(app);
    } catch (e) {
      rethrow;
    } finally {
      binding.allowFirstFrame();
    }
  }
}
