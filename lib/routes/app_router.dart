import 'package:go_router/go_router.dart';
import 'package:nav_app_cifo/details_page.dart';
import 'package:nav_app_cifo/home_page.dart';
import 'package:nav_app_cifo/product_page.dart';
import 'package:nav_app_cifo/profile_page.dart';
import 'package:nav_app_cifo/second_page.dart';

enum AppRouter { home, second, product, details, profile }

final goRouter = GoRouter(
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      name: AppRouter.home.name,
      builder: (context, state) {
        return HomePage();
      },
      routes: [
        GoRoute(
          path: 'second',
          name: AppRouter.home.name,
          builder: (context, state) {
            return SecondPage();
          },
          routes: [
            GoRoute(
              path: 'profile',
              name: AppRouter.home.name,
              builder: (context, state) {
                return ProfilePage();
              },
            ),
            GoRoute(
              path: 'product',
              name: AppRouter.home.name,
              builder: (context, state) {
                return ProductPage();
              },
              routes: [
                GoRoute(
                  path: 'details',
                  name: AppRouter.home.name,
                  builder: (context, state) {
                    return DetailsPage();
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
