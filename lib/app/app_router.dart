
import 'package:go_router/go_router.dart';
import 'package:todo/app/routes.dart';
import 'package:todo/data/models/note.dart';
import 'package:todo/presentation/screens/add_edit_note_screen.dart';
import 'package:todo/presentation/screens/dashboard_screen.dart';
import 'package:todo/presentation/screens/splash_screen.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.dashboard,
        builder: (context, state) => const DashboardScreen(),
        routes: [
          GoRoute(
            path: Routes.addEditNote,
            builder: (context, state) {
              final note = state.extra as Note?;
              return AddEditNoteScreen(note: note);
            },
          ),
        ],
      ),
    ],
  );
}
