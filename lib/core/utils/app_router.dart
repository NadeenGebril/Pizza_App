import 'package:go_router/go_router.dart';
import 'package:pizza_app/features/splach/presentation/view/splach_view.dart';

abstract class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplachView()),
    ],
  );
}
