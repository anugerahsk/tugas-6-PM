import 'package:flutter/widgets.dart';
import '../repositories/post_repository.dart';
import '../repositories/post_repository_impl.dart';
import '../repositories/user_repository.dart';
import '../repositories/user_repository_impl.dart';
import '../services/api_service.dart';

/// Penyedia dependency aplikasi (singleton).
///
/// Satu instance [ApiService] dipakai bersama oleh semua repository.
class DependencyInjector {
  DependencyInjector._();

  /// Satu-satunya instance injector.
  static final DependencyInjector instance = DependencyInjector._();

  /// Instance [ApiService] tunggal (dibuat saat pertama dipakai).
  late final ApiService apiService = ApiService();

  /// Repository pengguna.
  late final UserRepository userRepository =
      UserRepositoryImpl(apiService: apiService);

  /// Repository post.
  late final PostRepository postRepository =
      PostRepositoryImpl(apiService: apiService);
}

/// InheritedWidget yang menyediakan [DependencyInjector] ke widget tree.
class DependencyScope extends InheritedWidget {
  final DependencyInjector injector;

  const DependencyScope({
    super.key,
    required this.injector,
    required super.child,
  });

  /// Mengambil injector dari [context].
  static DependencyInjector of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<DependencyScope>();
    assert(scope != null, 'DependencyScope tidak ditemukan di context');
    return scope!.injector;
  }

  @override
  bool updateShouldNotify(DependencyScope oldWidget) =>
      injector != oldWidget.injector;
}
