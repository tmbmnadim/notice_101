import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notice/presentation/views/notice_screen.dart';

class AppRoutes {
  static const String notice = '/notice';

  static final GoRouter router = GoRouter(
    initialLocation: notice,
    routes: [
      GoRoute(path: notice, builder: (context, state) => NoticeScreen()),
    ],
  );
}
