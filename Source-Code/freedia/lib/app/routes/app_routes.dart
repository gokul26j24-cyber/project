import 'package:material_ui/material_ui.dart';

import '../../features/articles/presentation/screens/constitutional_articles_screen.dart';
import '../../features/daily_learning/presentation/screens/daily_learning_screen.dart';
import '../../features/duties/presentation/screens/fundamental_duties_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/quiz/presentation/screens/quiz_screen.dart';
import '../../features/saved/presentation/screens/saved_items_screen.dart';
import '../../features/rights/presentation/screens/constitutional_remedies_screen.dart';
import '../../features/rights/presentation/screens/cultural_educational_screen.dart';
import '../../features/rights/presentation/screens/fundamental_rights_dashboard.dart';
import '../../features/rights/presentation/screens/right_against_exploitation_screen.dart';
import '../../features/rights/presentation/screens/right_to_equality_screen.dart';
import '../../features/rights/presentation/screens/right_to_freedom_screen.dart';
import '../../features/rights/presentation/screens/right_to_religion_screen.dart';
import '../../features/search/presentation/screens/global_search_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/welcome/presentation/screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String home = '/';
  static const String rightsDashboard = '/rights-dashboard';
  static const String rightToEquality = '/rights/equality';
  static const String rightToFreedom = '/rights/freedom';
  static const String rightAgainstExploitation = '/rights/exploitation';
  static const String rightToReligion = '/rights/religion';
  static const String culturalEducational = '/rights/cultural-educational';
  static const String constitutionalRemedies = '/rights/remedies';
  static const String fundamentalDuties = '/duties';
  static const String articles = '/articles';
  static const String search = '/search';
  static const String dailyLearning = '/daily-learning';
  static const String quiz = '/quiz';
  static const String savedItems = '/saved';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        welcome: (_) => const WelcomeScreen(),
        home: (_) => const HomeScreen(),
        rightsDashboard: (_) => const FundamentalRightsDashboard(),
        rightToEquality: (_) => const RightToEqualityScreen(),
        rightToFreedom: (_) => const RightToFreedomScreen(),
        rightAgainstExploitation: (_) => const RightAgainstExploitationScreen(),
        rightToReligion: (_) => const RightToReligionScreen(),
        culturalEducational: (_) => const CulturalEducationalScreen(),
        constitutionalRemedies: (_) => const ConstitutionalRemediesScreen(),
        fundamentalDuties: (_) => const FundamentalDutiesScreen(),
        articles: (_) => const ConstitutionalArticlesScreen(),
        search: (_) => const GlobalSearchScreen(),
        dailyLearning: (_) => const DailyLearningScreen(),
        quiz: (_) => const QuizScreen(),
        savedItems: (_) => const SavedItemsScreen(),
        profile: (_) => const ProfileScreen(),
      };
}
