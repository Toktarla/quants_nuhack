import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_bank/bootstrap.dart';
import 'package:ai_bank/src/app/presentation/widgets/material_context.dart';
import 'package:ai_bank/src/config/database/preferences/app_config_manager.dart';
import 'package:ai_bank/src/config/di/dependency_scope.dart';
import 'package:ai_bank/src/config/router/router.dart';
import 'package:ai_bank/src/features/initialization/logic/initialization_processor.dart';
import 'package:ai_bank/src/features/initialization/logic/initialization_steps.dart';
import 'package:ai_bank/src/features/initialization/models/initialization_result.dart';

class App extends StatefulWidget
    with InitializationSteps, InitializationProcessor {
  App({required this.result, super.key});

  final InitializationResult result;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    final firstRun = AppConfigManager.instance.isFirstRun;
    _router = createRouter(firstRun: firstRun);

    // ignore: invalid_use_of_visible_for_testing_member
    talker.debug('📜 ${_router.configuration.debugKnownRoutes()}');
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // blocs
      ],
      child: DependenciesScope(
        dependencies: widget.result.dependencies,
        repositories: widget.result.repositories,
        child: MaterialContext(routerConfig: _router),
      ),
    );
  }
}
