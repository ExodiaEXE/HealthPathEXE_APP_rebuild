import 'package:flutter_riverpod/flutter_riverpod.dart';

// Định nghĩa các giai đoạn trải nghiệm của Hố Đen Xả Stress
enum VentingStep { input, burning, completed }

class VentingState {
  final String text;
  final VentingStep currentStep;

  VentingState({
    this.text = '',
    this.currentStep = VentingStep.input,
  });

  VentingState copyWith({String? text, VentingStep? currentStep}) {
    return VentingState(
      text: text ?? this.text,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}

class VentingNotifier extends StateNotifier<VentingState> {
  VentingNotifier() : super(VentingState());

  void updateText(String val) => state = state.copyWith(text: val);

  // Kích hoạt hiệu ứng đốt cháy tàn tro
  void startBurning() {
    if (state.text.trim().isEmpty) return;
    state = state.copyWith(currentStep: VentingStep.burning);
  }

  // Chuyển sang màn hình thông điệp chữa lành
  void completeBurning() {
    state = state.copyWith(currentStep: VentingStep.completed);
  }

  // Reset hoàn toàn để chuẩn bị cho lần xả stress tiếp theo (Xóa sạch dấu vết khỏi RAM)
  void reset() {
    state = VentingState();
  }
}

final ventingProvider = StateNotifierProvider.autoDispose<VentingNotifier, VentingState>((ref) {
  return VentingNotifier();
});