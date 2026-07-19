import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 1. Dữ liệu trạng thái bất biến của màn hình Reset Password (Immutable State)
class ResetPasswordState {
  final String password;
  final String confirmPassword;
  final bool isPasswordObscured;
  final bool isConfirmPasswordObscured;
  final String? passwordError;
  final String? confirmPasswordError;

  const ResetPasswordState({
    this.password = '',
    this.confirmPassword = '',
    this.isPasswordObscured = true,
    this.isConfirmPasswordObscured = true,
    this.passwordError,
    this.confirmPasswordError,
  });

  // --- Các thuộc tính kiểm tra điều kiện thời gian thực (Real-time Getters) ---
  bool get hasMin8Chars => password.length >= 8;

  bool get hasUpperAndLower =>
      password.contains(RegExp(r'[a-z]')) && password.contains(RegExp(r'[A-Z]'));

  bool get hasSpecialChar =>
      password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

  // Tính toán tỷ lệ phần trăm tiến trình cho LinearProgressIndicator
  double get strengthPercent {
    if (password.isEmpty) return 0.0;
    int score = 0;
    if (hasMin8Chars) score++;
    if (hasUpperAndLower) score++;
    if (hasSpecialChar) score++;
    return score / 3.0;
  }

  // Xác định chuỗi văn bản đại diện cho độ mạnh mật khẩu
  String get strengthText {
    if (password.isEmpty) return '';
    final score = (strengthPercent * 3).round();
    if (score == 1) return 'Yếu';
    if (score == 2) return 'Trung bình';
    if (score == 3) return 'Mạnh';
    return 'Yếu';
  }

  // Trạng thái valid để hiển thị tích xanh chuẩn chỉnh trên AuthTextField
  bool get isValidPassword => password.isNotEmpty && passwordError == null && strengthPercent == 1.0;

  bool get isValidConfirmPassword =>
      confirmPassword.isNotEmpty && confirmPasswordError == null && password == confirmPassword;

  // Trạng thái tổng thể để kích hoạt hoặc vô hiệu hóa nút bấm xác nhận
  bool get isFormValid => strengthPercent == 1.0 && password == confirmPassword && confirmPassword.isNotEmpty;

  ResetPasswordState copyWith({
    String? password,
    String? confirmPassword,
    bool? isPasswordObscured,
    bool? isConfirmPasswordObscured,
    String? passwordError,
    String? confirmPasswordError,
  }) {
    return ResetPasswordState(
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordObscured: isPasswordObscured ?? this.isPasswordObscured,
      isConfirmPasswordObscured: isConfirmPasswordObscured ?? this.isConfirmPasswordObscured,
      passwordError: passwordError, // Cho phép gán null xóa lỗi
      confirmPasswordError: confirmPasswordError, // Cho phép gán null xóa lỗi
    );
  }
}

/// 2. Bộ điều khiển xử lý logic nghiệp vụ biến đổi trạng thái (Business Logic Component)
class ResetPasswordNotifier extends AutoDisposeNotifier<ResetPasswordState> {
  @override
  ResetPasswordState build() => const ResetPasswordState();

  void updatePassword(String value) {
    // Khi người dùng thay đổi text, xóa bỏ thông báo lỗi cũ ngay lập tức
    state = state.copyWith(
      password: value,
      passwordError: null,
    );
  }

  void updateConfirmPassword(String value) {
    state = state.copyWith(
      confirmPassword: value,
      confirmPasswordError: null,
    );
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordObscured: !state.isPasswordObscured);
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(isConfirmPasswordObscured: !state.isConfirmPasswordObscured);
  }

  /// Quét lỗi toàn diện khi người dùng bấm nút Submit
  bool validateAll() {
    String? pError;
    String? cpError;

    if (state.password.isEmpty) {
      pError = 'Vui lòng nhập mật khẩu mới';
    } else if (state.strengthPercent < 1.0) {
      pError = 'Mật khẩu mới chưa đáp ứng đủ tiêu chí an toàn';
    }

    if (state.confirmPassword.isEmpty) {
      cpError = 'Vui lòng xác nhận mật khẩu';
    } else if (state.password != state.confirmPassword) {
      cpError = 'Mật khẩu xác nhận không trùng khớp';
    }

    state = state.copyWith(
      passwordError: pError,
      confirmPasswordError: cpError,
    );

    return pError == null && cpError == null;
  }
}

// Khởi tạo Provider quản lý vùng nhớ độc lập cho luồng đổi mật khẩu
final resetPasswordProvider =
NotifierProvider.autoDispose<ResetPasswordNotifier, ResetPasswordState>(ResetPasswordNotifier.new);