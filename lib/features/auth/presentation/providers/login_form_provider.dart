import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginFormState {
  final String email;
  final String password;
  final bool isPasswordObscured;
  final String? emailError;
  final String? passwordError;

  LoginFormState({
    this.email = '',
    this.password = '',
    this.isPasswordObscured = true,
    this.emailError,
    this.passwordError,
  });

  // Tự động kích hoạt tích xanh khi thỏa mãn điều kiện thực tế
  bool get isValidEmail =>
      email.trim().isNotEmpty &&
          emailError == null &&
          RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email.trim());

  bool get isValidPassword => password.isNotEmpty && password.length >= 6 && passwordError == null;

  LoginFormState copyWith({
    String? email,
    String? password,
    bool? isPasswordObscured,
    String? Function()? emailError,
    String? Function()? passwordError,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordObscured: isPasswordObscured ?? this.isPasswordObscured,
      emailError: emailError != null ? emailError() : this.emailError,
      passwordError: passwordError != null ? passwordError() : this.passwordError,
    );
  }
}

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  LoginFormNotifier() : super(LoginFormState());

  void updateEmail(String val) {
    state = state.copyWith(
      email: val,
      emailError: () {
        if (val.trim().isEmpty) return null; // Không báo đỏ khi đang xóa trống form
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val.trim())) {
          return 'Email không đúng định dạng (Ví dụ: abc@gmail.com)';
        }
        return null;
      },
    );
  }

  void updatePassword(String val) {
    state = state.copyWith(
      password: val,
      passwordError: () => null, // Xóa thông báo lỗi khi người dùng bắt đầu nhập lại dữ liệu
    );
  }

  void togglePasswordVisibility() => state = state.copyWith(isPasswordObscured: !state.isPasswordObscured);

  // Kiểm tra biểu mẫu tổng thể trước khi gửi dữ liệu lên Server
  bool validateAll() {
    final emailEmpty = state.email.trim().isEmpty;
    final emailInvalid = !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(state.email.trim());
    final passwordEmpty = state.password.isEmpty;

    state = state.copyWith(
      emailError: () => emailEmpty ? 'Email không được để trống' : (emailInvalid ? 'Email không đúng định dạng' : null),
      passwordError: () => passwordEmpty ? 'Mật khẩu không được để trống' : null,
    );

    return !(emailEmpty || emailInvalid || passwordEmpty);
  }
}

final loginFormProvider = StateNotifierProvider.autoDispose<LoginFormNotifier, LoginFormState>((ref) {
  return LoginFormNotifier();
});