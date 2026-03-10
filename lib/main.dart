import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/colors.dart';
import 'core/providers.dart';

import 'features/home/home_screen.dart';
import 'features/production/production_screen.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const PodcastRoomApp(),
    ),
  );
}

class PodcastRoomApp extends StatelessWidget {
  const PodcastRoomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Podcast Room AI',
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.broadcastPurple,
        scaffoldBackgroundColor: AppColors.softStudioBlack,
        barBackgroundColor: AppColors.softStudioBlack,
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(fontFamily: '.SF Pro Text'),
        ),
      ),
      home: MainTabBar(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainTabBar extends ConsumerWidget {
  const MainTabBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Determine current theme settings for customized look
    final settings = ref.watch(settingsProvider);

    // Adjust colors based on mock appearance mode settings
    Color activeColor = AppColors.broadcastPurple;
    Color inactiveColor = AppColors.subtleText;

    if (settings.appearanceMode == 'Creator Dark') {
      activeColor = AppColors.broadcastPurple;
    } else if (settings.appearanceMode == 'Neon Podcast') {
      activeColor = AppColors.podcastOrange;
    } else if (settings.appearanceMode == 'Broadcast Light') {
      activeColor = AppColors.softCyan;
    }

    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: AppColors.softStudioBlack.withValues(alpha: 0.8), // Blurred effect will apply behind this
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.mic_solid),
            label: 'Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_stack_3d_up),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        return CupertinoTabView(
          builder: (BuildContext context) {
            switch (index) {
              case 0:
                return const HomeScreen();
              case 1:
                return const ProductionScreen();
              case 2:
                return const HistoryScreen();
              case 3:
                return const SettingsScreen();
              default:
                return const HomeScreen();
            }
          },
        );
      },
    );
  }
}
