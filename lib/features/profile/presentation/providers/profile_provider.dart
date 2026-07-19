import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import '../../../../core/theme/app_colors.dart';

/// 1. Dữ liệu trạng thái của thực thể Profile (Immutable State)
class ProfileState {
  final String name;
  final String email;
  final String? localAvatarPath;
  final String avatarUrl;
  final int journeyDays;

  const ProfileState({
    required this.name,
    required this.email,
    this.localAvatarPath,
    required this.avatarUrl,
    required this.journeyDays,
  });

  ProfileState copyWith({
    String? name,
    String? email,
    String? localAvatarPath,
    String? avatarUrl,
    int? journeyDays,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      localAvatarPath: localAvatarPath ?? this.localAvatarPath,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      journeyDays: journeyDays ?? this.journeyDays,
    );
  }
}

/// 2. Lớp hạ tầng (Infrastructure Service) đóng gói logic của bên thứ 3
class AvatarPickerService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndCropAvatar() async {
    try {
      // Thực hiện chọn ảnh từ thư viện thiết bị
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );
      if (image == null) return null;

      // Thực hiện cắt/chỉnh sửa tỷ lệ ảnh
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: image.path,
        compressQuality: 80,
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

      return croppedFile?.path;
    } catch (e) {
      debugPrint("Lỗi AvatarPickerService: $e");
      return null;
    }
  }
}

// Cung cấp instance của AvatarPickerService thông qua Riverpod
final avatarPickerServiceProvider =
    Provider.autoDispose<AvatarPickerService>((ref) {
  return AvatarPickerService();
});

/// 3. Bộ điều khiển logic nghiệp vụ (Business Logic Component) độc lập với UI
class ProfileNotifier extends AutoDisposeNotifier<ProfileState> {
  @override
  ProfileState build() {
    return const ProfileState(
      name: 'Minh Anh',
      email: 'anhyen.mental@gmail.com',
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
      journeyDays: 42,
    );
  }

  void updateProfileInfo(String newName, String newEmail) {
    state = state.copyWith(name: newName, email: newEmail);
  }

  /// UI gọi hàm này, Notifier tự động tương tác với Service hạ tầng để cập nhật trạng thái
  Future<void> handleAvatarSelection() async {
    final pickerService = ref.read(avatarPickerServiceProvider);
    final croppedPath = await pickerService.pickAndCropAvatar();

    if (croppedPath != null) {
      state = state.copyWith(localAvatarPath: croppedPath);
    }
  }
}

// Khởi tạo Provider toàn cục để lắng nghe dữ liệu User
final profileProvider =
    NotifierProvider.autoDispose<ProfileNotifier, ProfileState>(
        ProfileNotifier.new);
