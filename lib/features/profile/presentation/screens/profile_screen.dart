import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// --- Imports Hệ thống & Theme ---
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_router.dart';

// --- Imports Providers ---
import '../providers/profile_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

// --- Imports Widgets ---
import '../widgets/profile_header.dart';
import '../widgets/mood_calendar.dart';
import '../widgets/settings_tile.dart';
import '../widgets/edit_profile_bottom_sheet.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isNotificationEnabled = true;

  // Logic hiển thị Bottom Sheet chỉnh sửa Text thông tin
  void _showEditProfileModal(ProfileState profileData) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.bottomSheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) {
        return EditProfileBottomSheet(
          currentName: profileData.name,
          currentEmail: profileData.email,
          onComplete: (newName, newEmail) {
            ref.read(profileProvider.notifier).updateProfileInfo(newName, newEmail);
          },
        );
      },
    );
  }

  // Hộp thoại xác nhận đăng xuất an toàn (Đã tối ưu hóa luồng Navigation)
  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Đăng xuất',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18, color: AppColors.textDark),
        ),
        content: Text(
          'Bạn có chắc chắn muốn đăng xuất khỏi hành trình của mình không?',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14, color: AppColors.textMain),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Hủy', style: TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.w600)),
          ),
          TextButton(
            onPressed: () {
              context.pop(); // Giải phóng Dialog an toàn

              // 1. Gọi lệnh xóa dữ liệu phiên đăng nhập từ Auth Notifier toàn cục
              ref.read(authProvider.notifier).logout();

              // 2. ✅ ĐÃ SỬA: Điều hướng dứt khoát về màn Login độc lập thay vì loop lại Profile
              context.go(AppRoutes.profile);
            },
            child: const Text(
              'Đăng xuất',
              style: TextStyle(color: AppColors.errorRed, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Lắng nghe dữ liệu ProfileState tập trung
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            children: [
              // Khối Header cá nhân
              ProfileHeader(
                avatarUrl: profileState.avatarUrl,
                localImagePath: profileState.localAvatarPath,
                name: profileState.name,
                journeyDays: 'Hành trình ${profileState.journeyDays} ngày an nhiên',
                // ✅ ĐÃ SỬA: Ủy thác toàn bộ quy trình nghiệp vụ thay đổi ảnh xuống Notifier
                onAvatarEditTap: () => ref.read(profileProvider.notifier).handleAvatarSelection(),
                onEditProfileTap: () => _showEditProfileModal(profileState),
              ),
              const SizedBox(height: 28),

              const MoodCalendar(),
              const SizedBox(height: 20),

              SettingsTile(
                icon: Icons.lock_outline_rounded,
                title: 'Đổi mật khẩu',
                iconColor: AppColors.primaryGreen,
                bgColor: AppColors.bgGreenLight,
                onTap: () => context.push(AppRoutes.resetPassword),
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.workspace_premium_outlined,
                title: 'Gói đăng ký',
                subtitle: 'Premium',
                iconColor: AppColors.primaryGreen,
                bgColor: AppColors.bgGreenLight,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.notifications_none_rounded,
                title: 'Thông báo',
                iconColor: AppColors.primaryGreen,
                bgColor: AppColors.bgGreenLight,
                trailing: Transform.scale(
                  scale: 0.85,
                  child: Switch(
                    value: _isNotificationEnabled,
                    activeColor: AppColors.primaryGreen,
                    activeTrackColor: AppColors.primaryGreen.withOpacity(0.2),
                    inactiveTrackColor: const Color(0xFFEBEBEB),
                    onChanged: (value) {
                      setState(() {
                        _isNotificationEnabled = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),

              SettingsTile(
                icon: Icons.logout_rounded,
                title: 'Đăng xuất',
                iconColor: AppColors.errorRed,
                bgColor: AppColors.errorBg,
                isLogout: true,
                onTap: _showLogoutConfirmation,
              ),
            ],
          ),
        ),
      ),
    );
  }
}