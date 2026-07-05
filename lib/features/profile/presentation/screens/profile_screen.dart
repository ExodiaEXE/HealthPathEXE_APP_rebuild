import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Sử dụng Riverpod nhất quán
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/profile_provider.dart'; // Đọc dữ liệu từ Provider tập trung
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
  final ImagePicker _picker = ImagePicker();

  // Logic Chọn ảnh gốc từ thiết bị
  Future<void> _pickAvatarImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );
      if (image != null) {
        _cropImage(image.path);
      }
    } catch (e) {
      debugPrint("Lỗi chọn ảnh: $e");
    }
  }

  // Logic Bước đệm cắt ảnh
  Future<void> _cropImage(String sourcePath) async {
    try {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: sourcePath,
        compressQuality: 80,
        //cropStyle: CropStyle.circle,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Chỉnh sửa ảnh đại diện',
            toolbarColor: AppColors.primaryGreen,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: 'Chỉnh sửa ảnh',
            cancelButtonTitle: 'Hủy',
            doneButtonTitle: 'Xong',
            aspectRatioLockEnabled: true,
          ),
        ],
      );

      if (croppedFile != null) {
        // 🔥 REFACTOR: Thay vì dùng setState, đẩy dữ liệu thẳng vào Riverpod Provider
        ref.read(profileProvider.notifier).updateLocalAvatar(croppedFile.path);
      }
    } catch (e) {
      debugPrint("Lỗi cắt ảnh: $e");
    }
  }

  // Logic hiển thị Bottom Sheet chỉnh sửa Text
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
            // 🔥 REFACTOR: Đẩy dữ liệu cập nhật thẳng vào Riverpod Provider
            ref.read(profileProvider.notifier).updateProfileInfo(newName, newEmail);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Lắng nghe liên tục sự thay đổi dữ liệu của ProfileState
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            children: [
              // Khối Header cá nhân đọc thông tin sạch từ Riverpod State
              ProfileHeader(
                avatarUrl: profileState.avatarUrl,
                localImagePath: profileState.localAvatarPath,
                name: profileState.name,
                journeyDays: 'Hành trình ${profileState.journeyDays} ngày an nhiên',
                onAvatarEditTap: _pickAvatarImage,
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
                onTap: () {},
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
                    activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.2),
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
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}