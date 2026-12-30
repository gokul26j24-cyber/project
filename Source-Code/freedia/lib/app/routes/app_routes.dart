import 'package:material_ui/material_ui.dart';

import '../../features/home/presentation/screens/home_screen.dart';

abstract final class AppRoutes {
  static const String home = '/';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
      };
}
