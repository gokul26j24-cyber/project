import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class FreediaApp extends StatelessWidget {
  const FreediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
