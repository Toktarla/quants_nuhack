import 'package:flutter/cupertino.dart';
import 'package:ai_bank/src/app/logic/app_runner.dart';
import 'package:ai_bank/src/features/initialization/logic/initialization_processor.dart';
import 'package:ai_bank/src/features/initialization/models/initialization_hook.dart';
import 'package:ai_bank/src/features/initialization/models/initialization_result.dart';
import 'package:ai_bank/src/features/initialization/presentation/pages/initialization_failed_app.dart';
import 'package:talker_flutter/talker_flutter.dart';

final talker = TalkerFlutter.init();

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  InitializationHook? hook;
  hook = InitializationHook.setup(
    onInitializing: _onInitializing,
    onInitialized: _onInitialized,
    onError: (step, error, stackTrace) {
      _onErrorFactory(step, error, stackTrace, hook!);
    },
    onInit: _onInit,
  );

  await AppRunner().initializeAndRun(hook);
}

// ==================== Initialization Callbacks ====================

/// `_onInitializing` is a callback function that is
/// called when the initialization process is started.
void _onInitializing(InitializationStepInfo info) {
  final percentage = ((info.step / info.stepsCount) * 100).toInt();
  talker.info(
    '🌀 Inited ${info.stepName} in ${info.msSpent} ms | '
    'Progress: $percentage%',
  );
}

/// `_onInitialized` is a callback function that is called when
/// the initialization process is completed.
void _onInitialized(InitializationResult result) {
  talker.info('🎉 Initialization completed in ${result.msSpent} ms');
}

/// `_onErrorFactory` is a factory function that creates an error
/// handling function.
void _onErrorFactory(
  int step,
  Object error,
  StackTrace stackTrace,
  InitializationHook hook,
) {
  talker.error('❗️ Initialization failed on step $step with error: $error');
  // FlutterNativeSplash.remove();
  runApp(
    InitializationFailedApp(
      error: error,
      stackTrace: stackTrace,
      retryInitialization: () => AppRunner().initializeAndRun(hook),
    ),
  );
}

/// `_onInit` is a callback function that is called when the
/// initialization process is started.
void _onInit() {
  talker.info('📱 App started');
}
