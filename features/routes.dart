import 'package:go_router/go_router.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/pages/cartPage.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/pages/favoritesPage.dart';

import '../pages/shoppingPage.dart';

final router2 = GoRouter(
  initialLocation: "/",
  routes: [
    GoRoute(path: "/", builder: (context, state) => ShoppingPage()),
    GoRoute(path: "/favorite", builder: (context, state) => Favoritespage()),
    GoRoute(path: "/cart", builder: (context, state) => Cartpage()),
  ],
);
