import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/screens/auth_welcome_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class ProfileGateScreen extends ConsumerWidget {
  const ProfileGateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Việc lắng nghe trạng thái diễn ra an toàn bên trong Widget Tree thông thường
    final authState = ref.watch(authProvider);

    if (authState.isAuthenticated) {
      return const ProfileScreen();
    } else {
      return const AuthWelcomeScreen();
    }
  }
}