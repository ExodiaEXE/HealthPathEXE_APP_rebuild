import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Định nghĩa trạng thái Auth State đầy đủ
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final String? errorMessage;
  final String? email; // Lưu email người dùng sau khi login thành công

  AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.errorMessage,
    this.email,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    String? Function()? errorMessage,
    String? Function()? email,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      email: email != null ? email() : this.email,
    );
  }
}

// 2. Định nghĩa Notifier xử lý logic đăng nhập thực tế (Async)
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  // Nhận cả Email và Password để xử lý xác thực
  Future<void> login({required String email, required String password}) async {
    // Bật trạng thái Loading và xóa thông báo lỗi cũ
    state = state.copyWith(isLoading: true, errorMessage: () => null);

    try {
      // ⏳ Giả lập gọi API lên Server mất 1.5 giây (Sau này bạn sẽ gọi qua Repository)
      await Future.delayed(const Duration(milliseconds: 1500));

      // Giả lập logic kiểm tra tài khoản
      if (email == "minh.an@gmail.com" && password == "123456Aa@") {
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          email: () => email,
        );
      } else {
        // Trả về lỗi nếu sai tài khoản/mật khẩu
        state = state.copyWith(
          isLoading: false,
          errorMessage: () => 'Tài khoản hoặc mật khẩu không chính xác!',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: () => 'Đã xảy ra lỗi kết nối. Vui lòng thử lại!',
      );
    }
  }

  void logout() {
    state = AuthState(); // Reset về trạng thái ban đầu
  }
}

// 3. Khai báo Provider sử dụng StateNotifier
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});