import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/di/containers/dependencies.dart';
import 'package:ai_bank/src/config/di/containers/repositories.dart';
import 'package:ai_bank/src/config/di/dependency_scope.dart';
import 'package:ai_bank/src/config/gen/assets.gen.dart';
import 'package:ai_bank/src/config/l10n/localization.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/config/styles/app_theme.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// InitializationFailedScreen widget
class InitializationFailedApp extends StatefulWidget {
  const InitializationFailedApp({
    required this.error,
    required this.stackTrace,
    this.retryInitialization,
    super.key,
  });

  /// The error that caused the initialization to fail.
  final Object error;

  /// The stack trace of the error that caused the initialization to fail.
  final StackTrace stackTrace;

  /// The callback that will be called when the retry button is pressed.
  ///
  /// If null, the retry button will not be shown.
  final AsyncCallback? retryInitialization;

  @override
  State<InitializationFailedApp> createState() =>
      _InitializationFailedAppState();
}

class _InitializationFailedAppState extends State<InitializationFailedApp> {
  /// Whether the initialization is in progress.
  final _inProgress = ValueNotifier<bool>(false);
  late final SharedPreferences _sharedPreferences;

  bool _isInitialized = false;

  /// ISpect fields
  final Talker _talker = TalkerFlutter.init();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  Future<void> _initialize() async {
    _sharedPreferences = await SharedPreferences.getInstance();
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  void dispose() {
    _inProgress.dispose();
    super.dispose();
  }

  Future<void> _retryInitialization() async {
    _inProgress.value = true;
    await widget.retryInitialization!();
    _inProgress.value = false;
  }

  @override
  Widget build(BuildContext context) => _isInitialized
      ? DependenciesScope(
          dependencies: Dependencies(),
          repositories: Repositories(),
          child: MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: L10n.delegates,
            supportedLocales: L10n.supportedLocales,
            home: _View(
              theme: LightThemeData.getTheme(),
              error: widget.error,
              retryInitialization: widget.retryInitialization != null
                  ? _retryInitialization
                  : null,
              stackTrace: widget.stackTrace,
              talker: _talker,
              locale: const Locale('ru'),
            ),
          ),
        )
      : MaterialApp(
          home: Scaffold(
            body: Center(
              child: Assets.images.appIcon.image(height: 90, width: 67),
            ),
          ),
        );
}

class _View extends StatelessWidget {
  const _View({
    required this.error,
    required this.stackTrace,
    required this.talker,
    required this.theme,
    required this.locale,
    this.retryInitialization,
  });

  final Object error;
  final AsyncCallback? retryInitialization;
  final StackTrace stackTrace;
  final Talker talker;
  final ThemeData theme;
  final Locale locale;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        context.localization.initializationFailed,
        style: AppTextStyles.f20w700.copyWith(color: AppColors.red),
      ),
    ),
    body: SingleChildScrollView(
      child: Column(
        children: [
          Text(
            context.localization.errorType(error.toString()),
            style: AppTextStyles.f16w500.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (retryInitialization != null)
                ElevatedButton(
                  onPressed: retryInitialization,
                  child: Row(
                    children: [
                      Text(
                        context.localization.retry,
                        style: AppTextStyles.f16w500,
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.refresh, size: 18, color: Colors.white),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  'StackTrace: \n$stackTrace',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 50,
                  style: AppTextStyles.f16w500.copyWith(color: AppColors.red),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
