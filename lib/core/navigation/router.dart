import 'dart:developer';

import 'package:go_router/go_router.dart';
import 'package:rick_morty_app/domain/entities/rate_entity.dart';
import 'package:rick_morty_app/presentation/views/detail_screen_view.dart';
import 'package:rick_morty_app/presentation/views/form_rating_screen_view.dart';
import 'package:rick_morty_app/presentation/views/home_screen_view.dart';
import 'package:rick_morty_app/presentation/views/list_screen_view.dart';
import 'package:rick_morty_app/presentation/views/ratings_screen_view.dart';

import '../../domain/entities/character_entity.dart';

final _route = GoRouter(
  initialLocation: "/",
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => HomeScreenView(
        navigationState: navigationShell,
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/",
              builder: (context, state) => const ListScreenView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/ratings",
              builder: (context, state) => const RatingsScreenView(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: "/detail/:id",
      builder: (context, state) {
        final String id = state.pathParameters['id'] ?? "";

        return DetailScreenView(id: id);
      },
      routes: [
        GoRoute(
          path: "/rate",
          builder: (context, state) {
            final extra = state.extra as Map?;
            final data = extra!['data'] as CharacterEntity;
            final prevData = extra['prev'] as RateEntity?;

            return FormRatingScreenView(
              data: data,
              prevRate: prevData,
            );
          },
        ),
      ]
    ),
  ],
);

final router = _route;