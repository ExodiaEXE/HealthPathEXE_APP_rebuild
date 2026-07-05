import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// --- Imports Audio Feature ---
import '../../features/audio/domain/entities/sound_track.dart';
import '../../features/audio/presentation/screens/sound_lobby_screen.dart';
import '../../features/audio/presentation/screens/audio_category_screen.dart';
import '../../features/audio/presentation/screens/audio_player_screen.dart';

// --- Imports Habit Feature ---
import 'package:rebuild_healthapp/features/habit/presentation/screens/habit_screen.dart';
//import 'package:rebuild_healthapp/features/habit/presentation/screens/create_habit_screen.dart'; // Màn hình tạo thói quen mới

// --- Imports Journal Features ---
import '../features/journal/presentation/screens/journal_hub_screen.dart';
import '../features/gratitude_journal/presentation/screens/gratitude_journal_screen.dart';
import '../features/venting_space/presentation/screens/venting_space_screen.dart';

// --- Imports Profile & Main Core ---
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/main/presentation/screens/scaffold_with_navbar.dart';

class AppRoutes {
  static const String lobby = habit;

  // Audio routes
  static const String audioLobby = '/audio';
  static const String audioCategory = '/audio/category';
  static const String audioPlayer = '/audio/player';

  // Habit routes
  static const String habit = '/habit';
  static const String createHabit = '/habit/create'; // Tuyến đường tạo thói quen mới

  // Diary/Journal routes
  static const String diary = '/diary';
  static const String lightDiary = '/diary/light';     // Nhật ký ánh sáng
  static const String privateSpace = '/diary/private'; // Không gian riêng tư

  // Profile route
  static const String profile = '/profile';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  // Khóa toàn cục điều hướng gốc (Dùng để mở các màn hình tràn viền, che mờ Bottom Bar)
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    initialLocation: AppRoutes.lobby,
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [

      /// -----------------------------------------------------------------
      /// CẤU TRÚC SHELL ROUTE (CHỨA BOTTOM NAVIGATION BAR)
      /// -----------------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          // 🌿 NHÁNH 1: THÓI QUEN
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.habit,
                builder: (context, state) => const HabitScreen(),
              ),
            ],
          ),

          // 🌿 NHÁNH 2: TRẠM ÂM THANH
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.audioLobby,
                builder: (context, state) => const SoundLobbyScreen(),
                routes: [
                  GoRoute(
                    path: 'category',
                    builder: (context, state) {
                      final category = state.extra as TrackCategory;
                      return AudioCategoryScreen(category: category);
                    },
                  ),
                  GoRoute(
                    path: 'player',
                    builder: (context, state) => const AudioPlayerScreen(),
                  ),
                ],
              ),
            ],
          ),

          // 🌿 NHÁNH 3: NHẬT KÝ (TAB TRUNG TÂM)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.diary,
                builder: (context, state) => const JournalHubScreen(), // Màn hình chính Nhật ký
                routes: [
                  GoRoute(
                    path: 'light', // Đường dẫn đầy đủ: /diary/light
                    builder: (context, state) => const GratitudeJournalScreen(), // Nhật ký ánh sáng
                  ),
                  GoRoute(
                    path: 'private', // Đường dẫn đầy đủ: /diary/private
                    builder: (context, state) => const VentingSpaceScreen(), // Không gian riêng tư
                  ),
                ],
              ),
            ],
          ),

          // 🌿 NHÁNH 4: HỒ SƠ CÁ NHÂN
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});