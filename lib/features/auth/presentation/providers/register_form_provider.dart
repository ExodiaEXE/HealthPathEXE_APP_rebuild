import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterFormState {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final bool isPasswordObscured;
  final bool isConfirmPasswordObscured;

  // Trạng thái lưu thông báo lỗi hướng dẫn người dùng
  final String? nameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  RegisterFormState({
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isPasswordObscured = true,
    this.isConfirmPasswordObscured = true,
    this.nameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
  });

  bool get hasMin8Chars => password.length >= 8;
  bool get hasUpperAndLower => password.contains(RegExp(r'[a-z]')) && password.contains(RegExp(r'[A-Z]'));
  bool get hasSpecialChar => password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  // Thêm các Getters này vào bên trong class RegisterFormState

  // 🆕 Tự động hiện tích xanh khi trường Họ & Tên không trống và không có lỗi
  bool get isValidName => name.trim().isNotEmpty && nameError == null;

  // 🆕 Tự động hiện tích xanh khi Email đúng định dạng và không trống
  bool get isValidEmail =>
      email.trim().isNotEmpty &&
          emailError == null &&
          RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email.trim());

  // 🆕 Mật khẩu phải ăn trọn 3 điểm kiểm tra độ mạnh
  bool get isValidPassword => password.isNotEmpty && passwordScore == 3 && passwordError == null;

  // 🆕 Xác nhận mật khẩu khớp hoàn toàn với mật khẩu chính
  bool get isValidConfirmPassword =>
      confirmPassword.isNotEmpty &&
          confirmPasswordError == null &&
          confirmPassword == password;

  int get passwordScore {
    int score = 0;
    if (hasMin8Chars) score++;
    if (hasUpperAndLower) score++;
    if (hasSpecialChar) score++;
    return score;
  }

  String get strengthText {
    if (password.isEmpty) return 'Chưa nhập';
    switch (passwordScore) {
      case 0:
        return 'Yếu';
      case 1:
        return 'Yếu';
      case 2:
        return 'Trung bình';
      case 3:
        return 'Mạnh';
      default:
        return 'Yếu';
    }
  }

  double get strengthPercent {
    if (password.isEmpty) return 0.0;
    return passwordScore / 3;
  }

  // Sử dụng Callback Function để hỗ trợ truyền giá trị null (xóa lỗi) chuẩn cú pháp Dart
  RegisterFormState copyWith({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    bool? isPasswordObscured,
    bool? isConfirmPasswordObscured,
    String? Function()? nameError,
    String? Function()? emailError,
    String? Function()? passwordError,
    String? Function()? confirmPasswordError,
  }) {
    return RegisterFormState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordObscured: isPasswordObscured ?? this.isPasswordObscured,
      isConfirmPasswordObscured: isConfirmPasswordObscured ?? this.isConfirmPasswordObscured,
      nameError: nameError != null ? nameError() : this.nameError,
      emailError: emailError != null ? emailError() : this.emailError,
      passwordError: passwordError != null ? passwordError() : this.passwordError,
      confirmPasswordError: confirmPasswordError != null ? confirmPasswordError() : this.confirmPasswordError,
    );
  }
}

class RegisterFormNotifier extends StateNotifier<RegisterFormState> {
  RegisterFormNotifier() : super(RegisterFormState());

  void updateName(String val) {
    state = state.copyWith(
      name: val,
      nameError: () => val.trim().isEmpty ? 'Họ và tên không được để trống' : null,
    );
  }

  void updateEmail(String val) {
    state = state.copyWith(
      email: val,
      emailError: () {
        if (val.trim().isEmpty) return 'Email không được để trống';
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val.trim())) {
          return 'Email không đúng định dạng (Ví dụ: abc@gmail.com)';
        }
        return null;
      },
    );
  }

  void updatePassword(String val) {
    final hasMin = val.length >= 8;
    final hasUpperLower = val.contains(RegExp(r'[a-z]')) && val.contains(RegExp(r'[A-Z]'));
    final hasSpecial = val.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    final score = (hasMin ? 1 : 0) + (hasUpperLower ? 1 : 0) + (hasSpecial ? 1 : 0);

    state = state.copyWith(
      password: val,
      passwordError: () {
        if (val.isEmpty) return 'Mật khẩu không được để trống';
        if (score < 3) return 'Mật khẩu chưa đủ mạnh. Hãy thỏa mãn các điều kiện bên dưới.';
        return null;
      },
    );

    // Kiểm tra chéo lại ô xác nhận nếu ô đó đã có dữ liệu trước
    if (state.confirmPassword.isNotEmpty) {
      updateConfirmPassword(state.confirmPassword);
    }
  }

  void updateConfirmPassword(String val) {
    state = state.copyWith(
      confirmPassword: val,
      confirmPasswordError: () {
        if (val.isEmpty) return 'Vui lòng xác nhận lại mật khẩu';
        if (val != state.password) return 'Mật khẩu xác nhận không trùng khớp';
        return null;
      },
    );
  }

  void togglePasswordVisibility() => state = state.copyWith(isPasswordObscured: !state.isPasswordObscured);
  void toggleConfirmPasswordVisibility() => state = state.copyWith(isConfirmPasswordObscured: !state.isConfirmPasswordObscured);

  // 💥 HÀM VALIDATE TOÀN DIỆN KHI ẤN NÚT SUBMIT FORM
  bool validateAll() {
    final nameEmpty = state.name.trim().isEmpty;
    final emailEmpty = state.email.trim().isEmpty;
    final emailInvalid = !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(state.email.trim());
    final passwordEmpty = state.password.isEmpty;
    final passwordInvalid = state.passwordScore < 3;
    final confirmEmpty = state.confirmPassword.isEmpty;
    final confirmInvalid = state.confirmPassword != state.password;

    state = state.copyWith(
      nameError: () => nameEmpty ? 'Họ và tên không được để trống' : null,
      emailError: () => emailEmpty ? 'Email không được để trống' : (emailInvalid ? 'Email không đúng định dạng (Ví dụ: abc@gmail.com)' : null),
      passwordError: () => passwordEmpty ? 'Mật khẩu không được để trống' : (passwordInvalid ? 'Mật khẩu chưa đủ mạnh. Hãy thỏa mãn các điều kiện bên dưới.' : null),
      confirmPasswordError: () => confirmEmpty ? 'Vui lòng xác nhận lại mật khẩu' : (confirmInvalid ? 'Mật khẩu xác nhận không trùng khớp' : null),
    );

    return !(nameEmpty || emailEmpty || emailInvalid || passwordEmpty || passwordInvalid || confirmEmpty || confirmInvalid);
  }
}

final registerFormProvider = StateNotifierProvider.autoDispose<RegisterFormNotifier, RegisterFormState>((ref) {
  return RegisterFormNotifier();
});