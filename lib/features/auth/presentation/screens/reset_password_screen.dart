import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';

// --- Imports Hệ thống & Providers ---
import '../providers/reset_password_provider.dart';
import '../widgets/auth_text_field.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;

  @override
  void initState() {
    super.initState();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uiState = ref.watch(resetPasswordProvider);
    final notifier = ref.read(resetPasswordProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    // Đồng bộ logic màu sắc tiến trình theo độ mạnh mật khẩu chuẩn Register
    Color strengthColor = AppColors.textMuted;
    if (uiState.strengthText.contains('Yếu')) {
      strengthColor = AppColors.errorRed;
    } else if (uiState.strengthText.contains('Trung bình')) {
      strengthColor = AppColors.primaryGreen;
    } else if (uiState.strengthText.contains('Mạnh')) {
      strengthColor = AppColors.infoBlue;
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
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
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Đặt mật khẩu mới',
                  style: textTheme.headlineLarge?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  'Mật khẩu mới phải khác mật khẩu đã dùng trước đó.',
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 14),
                ),
                const SizedBox(height: 32),

                // 1. Ô nhập mật khẩu mới
                AuthTextField(
                  focusNode: _passwordFocusNode,
                  textInputAction: TextInputAction.next,
                  errorText: uiState.passwordError,
                  isValid: uiState.isValidPassword,
                  onSubmitted: (_) => FocusScope.of(context).requestFocus(_confirmPasswordFocusNode),
                  prefixIcon: Icons.lock_outline_rounded,
                  hintText: 'Mật khẩu mới',
                  obscureText: uiState.isPasswordObscured,
                  onChanged: (value) => notifier.updatePassword(value),
                  suffixIcon: IconButton(
                    icon: Icon(
                      uiState.isPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                    onPressed: () => notifier.togglePasswordVisibility(),
                  ),
                ),
                const SizedBox(height: 12),

                // 2. Bộ đánh giá tiến trình độ mạnh mật khẩu mượt mà (Đồng bộ chuẩn Register)
                if (uiState.password.isNotEmpty) ...[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: uiState.strengthPercent,
                                backgroundColor: AppColors.textLightGrey.withOpacity(0.2),
                                valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
                                minHeight: 4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Độ mạnh: ${uiState.strengthText}',
                        style: textTheme.bodySmall?.copyWith(
                          color: strengthColor,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildRuleRow(label: 'Ít nhất 8 ký tự', isDone: uiState.hasMin8Chars, textTheme: textTheme),
                      _buildRuleRow(label: 'Có chữ hoa và chữ thường', isDone: uiState.hasUpperAndLower, textTheme: textTheme),
                      _buildRuleRow(label: 'Có ký tự đặc biệt (!@#...)', isDone: uiState.hasSpecialChar, textTheme: textTheme),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // 3. Ô Xác nhận lại mật khẩu mới
                AuthTextField(
                  focusNode: _confirmPasswordFocusNode,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) => notifier.updateConfirmPassword(value),
                  errorText: uiState.confirmPasswordError,
                  isValid: uiState.isValidConfirmPassword,
                  onSubmitted: (_) => _submitResetPassword(),
                  prefixIcon: Icons.lock_clock_outlined,
                  hintText: 'Xác nhận mật khẩu mới',
                  obscureText: uiState.isConfirmPasswordObscured,
                  suffixIcon: IconButton(
                    icon: Icon(
                      uiState.isConfirmPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                    onPressed: () => notifier.toggleConfirmPasswordVisibility(),
                  ),
                ),
                const SizedBox(height: 40),

                // 4. Nút Xác nhận đổi mật khẩu (Trạng thái màu nền chuyển dịch thông minh)
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: uiState.isFormValid ? AppColors.primaryGreen : AppColors.buttonSecondary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                    onPressed: _submitResetPassword,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check,
                          color: uiState.isFormValid ? Colors.white : AppColors.textDark,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Xác nhận đổi mật khẩu',
                          style: textTheme.bodyLarge?.copyWith(
                            color: uiState.isFormValid ? Colors.white : AppColors.textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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

  // 💥 XỬ LÝ FOCUS THÔNG MINH KHI ĐỔI MẬT KHẨU KHÔNG THÀNH CÔNG
  void _submitResetPassword() {
    final isValid = ref.read(resetPasswordProvider.notifier).validateAll();

    if (!isValid) {
      final currentForm = ref.read(resetPasswordProvider);

      // Điểm tập trung tiêu điểm nhảy thông minh tương tự RegisterScreen
      if (currentForm.passwordError != null) {
        FocusScope.of(context).requestFocus(_passwordFocusNode);
      } else if (currentForm.confirmPasswordError != null) {
        FocusScope.of(context).requestFocus(_confirmPasswordFocusNode);
      }
      return; // Dừng tiến trình
    }

    // Nếu mọi dữ liệu chuẩn xác, đóng màn hình hoàn thành chu trình bảo mật
    context.pop();
  }

  Widget _buildRuleRow({required String label, required bool isDone, required TextTheme textTheme}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle_outline_rounded : Icons.radio_button_unchecked_rounded,
            color: isDone ? AppColors.primaryGreen : AppColors.textMuted,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: isDone ? AppColors.primaryGreen : AppColors.textMuted,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}