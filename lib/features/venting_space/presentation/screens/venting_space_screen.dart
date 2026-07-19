import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/features/habit/presentation/screens/habit_screen.dart';
import '../providers/venting_provider.dart';
import '../widgets/burning_particles.dart';

class VentingSpaceScreen extends ConsumerWidget {
  const VentingSpaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ventingProvider);
    final notifier = ref.read(ventingProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFF1A1D24), // Tông màu tối sâu thẳm cách biệt
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white60, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        // title: const Text(
        //   'KHÔNG GIAN RIÊNG TƯ',
        //   style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
        // ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔥 ĐÓN NHẬN HERO TRÙNG KHỚP TAG TỪ CARD BAY SANG
            Hero(
              tag: 'journal_moon_icon_hero',
              child: Icon(Icons.cloud_queue_rounded, color: Colors.blueGrey, size: 20),
            ),
            SizedBox(width: 8),
            Text(
              'KHÔNG GIAN RIÊNG TƯ',
              style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _buildCurrentStep(state, notifier, context),
        ),
      ),
    );
  }

  Widget _buildCurrentStep(VentingState state, VentingNotifier notifier, BuildContext context) {
    switch (state.currentStep) {
    // 📝 GIAI ĐOẠN 1: NHẬP LIỆU UẤT ỨC (Bám sát image_5f3785.jpg)
      case VentingStep.input:
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Banner bảo mật tuyệt đối mẫu khiêng vệ sĩ
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color:  Colors.black38.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.shield_outlined, color: Colors.green.shade400, size: 20),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Những gì bạn viết ở đây sẽ không được lưu lại. Tuyệt đối an toàn.',
                        style: TextStyle(color: Colors.white54, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'Điều gì làm bạn cảm thấy không vui ngày hôm nay ?',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 15, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 40),

              Expanded(
                child: TextField(
                  maxLines: null,
                  style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.5, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                  onChanged: notifier.updateText,
                  decoration: InputDecoration(
                    hintText: 'Trút bỏ gánh nặng tại đây...',
                    hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.15), fontSize: 18),
                    border: InputBorder.none,
                  ),
                ),
              ),

              // Nút Chấp Bút
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: state.text.trim().isNotEmpty ? const Color(0xFF7FA993) : Colors.white10,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: state.text.trim().isNotEmpty ? notifier.startBurning : null,
                  child: Text(
                    'Chấp bút',
                    style: TextStyle(
                      color: state.text.trim().isNotEmpty ? const Color(0xFF1A1D24) : Colors.white24,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

    // 🔥 GIAI ĐOẠN 2: ĐANG HÓA THÀNH TRO (Bám sát vế trái image_5f89a0.png)
      case VentingStep.burning:
        return Stack(
          children: [
            BurningParticles(onAnimationComplete: notifier.completeBurning),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Dòng chữ mờ dần tan biến lãng mạn
                    AnimatedOpacity(
                      opacity: 0.15,
                      duration: const Duration(seconds: 3),
                      child: Text(
                        state.text.length > 60 ? '${state.text.substring(0, 60)}...' : state.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white70, fontSize: 16, fontStyle: FontStyle.italic),
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Text(
                      'Đang hóa thành tro...',
                      style: TextStyle(color: Color(0xFFD4A373), fontSize: 14, letterSpacing: 1.2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );

    // ✨ GIAI ĐOẠN 3: GỬI ĐI & XIN LỖI NỖI BUỒN (Bám sát vế phải image_5f89a0.png)
      case VentingStep.completed:
        return Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Biểu tượng tích tròn tối giản thanh lịch
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: Colors.blueGrey, size: 36),
              ),
              const SizedBox(height: 32),

              const Text(
                'Những cảm xúc tiêu cực của bạn đã được gửi đi rồi.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
              ),
              const SizedBox(height: 16),

              const Text(
                'Bạn đã vất vả rồi, hít một hơi thật sâu nhé.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 64),

              // Nút phụ trợ dẫn dắt bài tập thở
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white70,
                  side: const BorderSide(color: Colors.white12),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.air_rounded, size: 18),
                label: const Text('Hít thở cùng mình một chút'),
                onPressed: () {
                  // Chuyển hướng người dùng về màn hình Tập thở (Trạm âm thanh chữa lành)
                  notifier.reset();
                  Navigator.pop(context);
                  //const HabitScreen();
                },
              ),
            ],
          ),
        );
    }
  }
}