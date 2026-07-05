import 'package:flutter_riverpod/flutter_riverpod.dart';

// Khai báo đối tượng lưu trữ trạng thái của Profile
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

// Notifier xử lý logic nghiệp vụ biến đổi trạng thái của Profile
class ProfileNotifier extends AutoDisposeNotifier<ProfileState> {
  @override
  ProfileState build() {
    return const ProfileState(
      name: 'Minh Anh',
      email: 'anhyen.mental@gmail.com',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
      journeyDays: 42,
    );
  }

  void updateProfileInfo(String newName, String newEmail) {
    state = state.copyWith(name: newName, email: newEmail);
  }

  void updateLocalAvatar(String path) {
    state = state.copyWith(localAvatarPath: path);
  }
}

// Khởi tạo Provider toàn cục để mọi màn hình có thể sử dụng dữ liệu User
final profileProvider = NotifierProvider.autoDispose<ProfileNotifier, ProfileState>(ProfileNotifier.new);