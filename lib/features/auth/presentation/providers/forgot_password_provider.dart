import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 1. Dữ liệu trạng thái bất biến của màn hình Quên mật khẩu
class ForgotPasswordState {
  final String email;
  final String? emailError;
  final bool isEmailSent;
  final bool isLoading;
  final String otp;
  final String? otpError;
  final int countdownSeconds;

  const ForgotPasswordState({
    this.email = '',
    this.emailError,
    this.isEmailSent = false,
    this.isLoading = false,
    this.otp = '',
    this.otpError,
    this.countdownSeconds = 300, // 5 phút đếm ngược (300 giây)
  });

  // --- Thuộc tính tính toán thời gian thực (Computed Getters) ---
  bool get isValidEmail {
    if (email.isEmpty) return false;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  bool get isValidOtp => otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);

  /// Định dạng giây thành chuỗi thời gian hiển thị dạng m:ss (Ví dụ: 4:24)
  String get formattedCountdown {
    final minutes = countdownSeconds ~/ 60;
    final seconds = countdownSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  ForgotPasswordState copyWith({
    String? email,
    String? emailError,
    bool? isEmailSent,
    bool? isLoading,
    String? otp,
    String? otpError,
    int? countdownSeconds,
  }) {
    return ForgotPasswordState(
      email: email ?? this.email,
      emailError: emailError,
      isEmailSent: isEmailSent ?? this.isEmailSent,
      isLoading: isLoading ?? this.isLoading,
      otp: otp ?? this.otp,
      otpError: otpError,
      countdownSeconds: countdownSeconds ?? this.countdownSeconds,
    );
  }
}

/// 2. Bộ điều khiển logic nghiệp vụ (Business Logic Notifier)
class ForgotPasswordNotifier extends AutoDisposeNotifier<ForgotPasswordState> {
  Timer? _countdownTimer;

  @override
  ForgotPasswordState build() {
    // Tự động hủy bộ đếm thời gian khi widget bị hủy (Unmount/Pop screen)
    ref.onDispose(() {
      _countdownTimer?.cancel();
    });
    return const ForgotPasswordState();
  }

  void updateEmail(String value) {
    state = state.copyWith(email: value, emailError: null);
  }

  void updateOtp(String value) {
    if (value.length <= 6) {
      state = state.copyWith(otp: value, otpError: null);
    }
  }

  /// Kích hoạt bộ đếm ngược thời gian chạy ngầm từng giây một
  void _startTimer() {
    _countdownTimer?.cancel();
    state = state.copyWith(countdownSeconds: 300); // Reset về 5 phút

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.countdownSeconds > 0) {
        state = state.copyWith(countdownSeconds: state.countdownSeconds - 1);
      } else {
        _countdownTimer?.cancel();
      }
    });
  }

  bool validateEmailForm() {
    if (state.email.isEmpty) {
      state = state.copyWith(emailError: 'Vui lòng nhập địa chỉ email');
      return false;
    } else if (!state.isValidEmail) {
      state = state.copyWith(emailError: 'Định dạng email không hợp lệ');
      return false;
    }
    return true;
  }

  /// Xử lý hành động gửi mã OTP về Email
  Future<bool> sendRecoveryEmail() async {
    if (!validateEmailForm()) return false;

    state = state.copyWith(isLoading: true);
    try {
      await Future.delayed(const Duration(milliseconds: 1000));
      state = state.copyWith(isLoading: false, isEmailSent: true);
      _startTimer(); // Bắt đầu đếm ngược ngay khi gửi mail thành công
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, emailError: 'Gửi mail thất bại');
      return false;
    }
  }

  /// Xử lý kiểm tra mã xác thực OTP người dùng nhập vào
  Future<bool> verifyOtp() async {
    if (state.otp.length < 6) {
      state = state.copyWith(otpError: 'Vui lòng nhập đầy đủ mã xác thực gồm 6 chữ số');
      return false;
    }

    state = state.copyWith(isLoading: true);
    try {
      await Future.delayed(const Duration(milliseconds: 800)); // Giả lập gọi API check OTP

      // Giả sử mã đúng (Logic thực tế sẽ kiểm tra kết quả trả về từ API)
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, otpError: 'Mã xác thực không đúng hoặc đã hết hạn');
      return false;
    }
  }
}

final forgotPasswordProvider =
NotifierProvider.autoDispose<ForgotPasswordNotifier, ForgotPasswordState>(ForgotPasswordNotifier.new);