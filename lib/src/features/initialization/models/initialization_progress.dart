import 'package:ai_bank/src/config/di/containers/dependencies.dart';
import 'package:ai_bank/src/config/di/containers/repositories.dart';

/// A class which represents the initialization progress.
final class InitializationProgress {
  const InitializationProgress({
    required this.dependencies,
    required this.repositories,
  });

  /// Mutable version of dependencies
  final Dependencies dependencies;

  /// Repositories
  final Repositories repositories;
}
