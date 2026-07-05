import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/features/profile/presentation/screens/profile_screen.dart';
import 'package:rebuild_healthapp/features/venting_space/presentation/screens/venting_space_screen.dart';
import '../core/theme/app_colors.dart';
import 'audio/presentation/screens/sound_lobby_screen.dart';
import 'gratitude_journal/presentation/screens/gratitude_journal_screen.dart';
import 'habit/presentation/screens/habit_screen.dart';
import 'journal/presentation/screens/journal_hub_screen.dart';

// Provider theo dõi index của Tab đang chọn
final navigationIndexProvider = StateProvider<int>((ref) => 0);

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationIndexProvider);

    // Danh sách 5 màn hình chính tương ứng 5 tính năng
    final List<Widget> screens = [
      const HabitScreen(),
      //const SoundBreathingScreen(),
      const SoundLobbyScreen(),
      const JournalHubScreen(),
      //const VentingSpaceScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300), // Hiệu ứng chuyển tab mượt mà
        child: screens[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        selectedItemColor: AppColors.primaryGreen,       // Màu khi được chọn (Ví dụ: xanh teal)
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.spa_outlined), activeIcon: Icon(Icons.spa), label: 'Thói quen'),
          BottomNavigationBarItem(icon: Icon(Icons.audiotrack_outlined), activeIcon: Icon(Icons.audiotrack), label: 'Âm thanh'),
          //BottomNavigationBarItem(icon: Icon(Icons.pets_outlined), activeIcon: Icon(Icons.pets), label: 'Thú cưng'),
          BottomNavigationBarItem(icon: Icon(Icons.book_outlined), activeIcon: Icon(Icons.book), label: 'Nhật ký'),
          //BottomNavigationBarItem(icon: Icon(Icons.health_and_safety_outlined), activeIcon: Icon(Icons.health_and_safety), label: 'Không gian'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Cá nhân'),
        ],
      ),
    );
  }
}