import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/login_form_provider.dart';
import '../widgets/auth_text_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;

  @override
  void initState() {
    super.initState();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formState = ref.watch(loginFormProvider);
    final formNotifier = ref.read(loginFormProvider.notifier);

    // Lấy trạng thái từ tiến trình nghiệp vụ Auth hệ thống (Giả định trạng thái của bạn)
    final authState = ref.watch(authProvider);
    final isLoading = authState.isLoading;

    // 🌟 CLEAN ARCHITECTURE: Lắng nghe trạng thái luồng để điều hướng thay vì pop thủ công
    ref.listen(authProvider, (previous, next) {
      if (next.isAuthenticated) {
        //context.pop(); // Chỉ đóng màn hình đăng nhập khi Core Module báo thành công
        context.go(AppRoutes.habit);
      } else if (next.errorMessage != null) {
        // Thông báo lỗi nhận được từ phía Server/Firebase một cách an toàn
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: AppColors.errorRed,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      // ⌨️ Keyboard Avoidance: Tự động tính toán đẩy layout tránh che khuất nút bấm
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: AppColors.cardLight,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textDark, size: 18),
              onPressed: () => context.pop(),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(), // Nhấp ra ngoài để thu bàn phím
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Đăng nhập',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Chào mừng trở lại! Hành trình của bạn vẫn đang chờ.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 32),

                // 1. Ô nhập Email (Auto-focus, Không lỗi đỏ mặc định, Hiện tích xanh khi Valid)
                AuthTextField(
                  focusNode: _emailFocusNode,
                  autofocus: false, // ✨ Tự động mở bàn phím ngay khi khởi chạy
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) => FocusScope.of(context).requestFocus(_passwordFocusNode),
                  prefixIcon: Icons.mail_outline_rounded,
                  hintText: 'minh.an@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  isValid: formState.isValidEmail,
                  errorText: formState.emailError,
                  onChanged: (value) => formNotifier.updateEmail(value),
                ),
                const SizedBox(height: 16),

                // 2. Ô nhập Mật khẩu (Mặc định ẩn, Đồng bộ nút ẩn/hiện, Tích xanh độc lập)
                AuthTextField(
                  focusNode: _passwordFocusNode,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submitLogin(formState, isLoading),
                  prefixIcon: Icons.lock_outline_rounded,
                  hintText: 'Mật khẩu',
                  obscureText: formState.isPasswordObscured,
                  isValid: formState.isValidPassword,
                  errorText: formState.passwordError,
                  onChanged: (value) => formNotifier.updatePassword(value),
                  suffixIcon: IconButton(
                    icon: Icon(
                      formState.isPasswordObscured
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                    onPressed: () => formNotifier.togglePasswordVisibility(),
                  ),
                ),

                // Nút Quên mật khẩu
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.push(AppRoutes.forgotPassword),
                    child: Text(
                      'Quên mật khẩu?',
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.primaryGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Nút Kích hoạt đăng nhập
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonSecondary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                    onPressed: isLoading ? null : () => _submitLogin(formState, isLoading),
                    child: isLoading
                        ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryGreen),
                      ),
                    )
                        : Text(
                      'Đăng nhập',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.textDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Hàm xử lý kiểm định tuần tự và gửi thông tin
  void _submitLogin(LoginFormState formState, bool isLoading) {
    if (isLoading) return;

    final isValid = ref.read(loginFormProvider.notifier).validateAll();
    if (!isValid) {
      final currentForm = ref.read(loginFormProvider);
      // Di chuyển tiêu điểm bàn phím linh hoạt đến đúng ô bị trống/sai cấu trúc đầu tiên
      if (currentForm.emailError != null) {
        FocusScope.of(context).requestFocus(_emailFocusNode);
      } else if (currentForm.passwordError != null) {
        FocusScope.of(context).requestFocus(_passwordFocusNode);
      }
      return;
    }

    // Thực thi gửi request thông tin lên tầng Business Core
    ref.read(authProvider.notifier).login(
      email: formState.email,
      password: formState.password,
    );
  }
}