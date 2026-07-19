import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/features/auth/presentation/providers/auth_provider.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/auth_welcome_screen.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/login_screen.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/register_screen.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:rebuild_healthapp/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:rebuild_healthapp/features/profile/presentation/screens/profile_gate_screen.dart';

// --- Imports Audio Feature ---
import '../../features/audio/domain/entities/sound_track.dart';
import '../../features/audio/presentation/screens/sound_lobby_screen.dart';
import '../../features/audio/presentation/screens/audio_category_screen.dart';
import '../../features/audio/presentation/screens/audio_player_screen.dart';

// --- Imports Habit Feature ---
import 'package:rebuild_healthapp/features/habit/presentation/screens/habit_screen.dart';

// --- Imports Journal Features ---
import '../features/journal/presentation/screens/journal_hub_screen.dart';
import '../features/gratitude_journal/presentation/screens/gratitude_journal_screen.dart';
import '../features/gratitude_journal/presentation/screens/journal_history_screen.dart';
import '../features/venting_space/presentation/screens/venting_space_screen.dart';

// --- Imports Profile & Main Core ---
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/main/presentation/screens/scaffold_with_navbar.dart';

class AppRoutes {
  static const String habit = '/habit';
  static const String lobby = '/habit';


  // Audio routes
  static const String audioLobby = '/audio';
  static const String audioCategory = '/audio/category';
  static const String audioPlayer = '/audio/player';

  // Diary/Journal routes
  static const String diary = '/diary';
  static const String lightDiary = '/diary/light';
  static const String journalHistory = '/diary/light/history';
  static const String privateSpace = '/diary/private';

  // Profile route
  static const String profile = '/profile';

  // 🔥 Khai báo các tuyến đường phục vụ luồng Authentication chuyên biệt
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    initialLocation: AppRoutes.lobby,
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [

      /// -----------------------------------------------------------------
      /// CẤU TRÚC SHELL ROUTE (CHỨA BOTTOM NAVIGATION BAR CỐ ĐỊNH)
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
                    pageBuilder: (context, state) {
                      final category = state.extra as TrackCategory;
                      return _buildFadeAndLiftPage(
                        state: state,
                        child: AudioCategoryScreen(category: category),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'player',
                    pageBuilder: (context, state) => _buildSlideUpPage(
                      state: state,
                      child: const AudioPlayerScreen(),
                    ),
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
                builder: (context, state) => const JournalHubScreen(),
                routes: [
                  GoRoute(
                    path: 'light',
                    pageBuilder: (context, state) => _buildFadeAndLiftPage(
                      state: state,
                      child: const GratitudeJournalScreen(),
                    ),
                    routes: [
                      GoRoute(
                        path: 'history',
                        pageBuilder: (context, state) => _buildFadeAndLiftPage(
                          state: state,
                          child: const JournalHistoryScreen(),
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'private',
                    pageBuilder: (context, state) => _buildPureFadePage(
                      state: state,
                      child: const VentingSpaceScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // 🌿 NHÁNH 4: HỒ SƠ CÁ NHÂN
          // StatefulShellBranch(
          //   routes: [
          //     GoRoute(
          //       path: AppRoutes.profile,
          //       builder: (context, state) {
          //         // 🔥 Bắt trạng thái từ Riverpod
          //         final authState = ref.watch(authProvider);
          //
          //         // Nếu đã đăng nhập -> Vào thẳng Profile cá nhân, ngược lại -> Hiện màn hình Chào mừng (Màn hình 1)
          //         if (authState.isAuthenticated) {
          //           return const ProfileScreen();
          //         } else {
          //           return const AuthWelcomeScreen();
          //         }
          //       },
          //     ),
          //   ],
          // ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                // ✨ HOÀN TOÀN TINH KHIẾT: Router không bị rebuild vô duyên nữa
                builder: (context, state) => const ProfileGateScreen(),
              ),
            ],
          ),
        ],
      ),

      /// -----------------------------------------------------------------
      /// 🚀 ĐƯỜNG DẪN AUTHENTICATION TOÀN CỤC (TRÀN VIỀN - CHE BOTTOM BAR)
      /// -----------------------------------------------------------------
      GoRoute(
        path: AppRoutes.login,
        parentNavigatorKey: rootNavigatorKey, // Đẩy lên Navigator gốc để phủ kín màn hình
        pageBuilder: (context, state) => _buildFadeAndLiftPage(state: state, child: const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.register,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => _buildFadeAndLiftPage(state: state, child: const RegisterScreen()),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => _buildFadeAndLiftPage(state: state, child: const VerifyEmailScreen()),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => _buildFadeAndLiftPage(state: state, child: const ForgotPasswordScreen()),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => _buildFadeAndLiftPage(state: state, child: const ResetPasswordScreen()),
      ),
    ],
  );
});

/// -----------------------------------------------------------------
/// 📑 CÁC HELPER FUNCTIONS TẠO HIỆU ỨNG CHUYỂN CẢNH (TRANSITION PROFILES)
/// -----------------------------------------------------------------

/// 🌸 1. Mẫu Fade & Lift (Mờ dần và nhấc nhẹ từ dưới lên 5%) - Phù hợp đa số các trang nội dung sạch sẽ
CustomTransitionPage _buildFadeAndLiftPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOutCubic).animate(animation),
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 0.05),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        ),
      );
    },
  );
}

/// 🎵 2. Mẫu Slide Up Full (Trượt thẳng đứng từ đáy lên) - Hoàn hảo cho giao diện phát nhạc (Audio Player)
CustomTransitionPage _buildSlideUpPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 450),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.0, 1.0), // Khởi hành hoàn toàn dưới đáy màn hình
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.fastLinearToSlowEaseIn, // Hiệu ứng kéo mượt có lực cản sang trọng giống iOS
        )),
        child: child,
      );
    },
  );
}

/// 🌌 3. Mẫu Pure Fade (Hòa tan nguyên bản) - Chuyển cảnh chậm, xoa dịu tâm lý để vào vùng xả stress tối an toàn
CustomTransitionPage _buildPureFadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 500), // Cho chuyển cảnh lâu hơn chút để mắt điều tiết theo tone màu tối
    reverseTransitionDuration: const Duration(milliseconds: 400),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOutQuad).animate(animation),
        child: child,
      );
    },
  );
}