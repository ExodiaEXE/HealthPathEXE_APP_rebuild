import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import '../../../../routes/app_router.dart';
import '../providers/register_form_provider.dart';
import '../widgets/auth_text_field.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  late final FocusNode _nameFocusNode;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;

  @override
  void initState() {
    super.initState();
    _nameFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(registerFormProvider);
    final formNotifier = ref.read(registerFormProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    Color strengthColor = AppColors.textMuted;
    if (formState.strengthText.contains('Yếu')) {
      strengthColor = AppColors.errorRed;
    } else if (formState.strengthText.contains('Trung bình')) {
      strengthColor = AppColors.primaryGreen;
    } else if (formState.strengthText.contains('Mạnh')) {
      strengthColor = AppColors.infoBlue;
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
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
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Tạo tài khoản',
                  style: textTheme.headlineLarge?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  'Hành trình của bạn bắt đầu từ đây. Chỉ cần vài giây.',
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 14),
                ),
                const SizedBox(height: 32),

                // 1. Ô Họ và tên
                AuthTextField(
                  focusNode: _nameFocusNode,
                  autofocus: false,
                  textInputAction: TextInputAction.next,
                  onChanged: (value) => formNotifier.updateName(value),
                  errorText: formState.nameError, // 🆕 Nhận thông báo lỗi động
                  isValid: formState.isValidName, // 🆕 Truyền trạng thái tích xanh
                  onSubmitted: (_) => FocusScope.of(context).requestFocus(_emailFocusNode),
                  prefixIcon: Icons.person_outline_rounded,
                  hintText: 'Nguyễn Minh An',
                  keyboardType: TextInputType.name,
                ),
                const SizedBox(height: 16),

                // 2. Ô Email
                AuthTextField(
                  focusNode: _emailFocusNode,
                  textInputAction: TextInputAction.next,
                  onChanged: (value) => formNotifier.updateEmail(value),
                  errorText: formState.emailError, // 🆕 Nhận thông báo lỗi động
                  isValid: formState.isValidEmail, // 🆕 Truyền trạng thái tích xanh
                  onSubmitted: (_) => FocusScope.of(context).requestFocus(_passwordFocusNode),
                  prefixIcon: Icons.mail_outline_rounded,
                  hintText: 'minh.an@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),

                // 3. Ô Mật khẩu
                AuthTextField(
                  focusNode: _passwordFocusNode,
                  textInputAction: TextInputAction.next,
                  errorText: formState.passwordError, // 🆕 Nhận thông báo lỗi động
                  isValid: formState.isValidPassword, // 🆕 Truyền trạng thái tích xanh (Hiện song song nút con mắt bên dưới)
                  onSubmitted: (_) => FocusScope.of(context).requestFocus(_confirmPasswordFocusNode),
                  prefixIcon: Icons.lock_outline_rounded,
                  hintText: 'Mật khẩu',
                  obscureText: formState.isPasswordObscured,
                  onChanged: (value) => formNotifier.updatePassword(value),
                  suffixIcon: IconButton(
                    icon: Icon(
                      formState.isPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                    onPressed: () => formNotifier.togglePasswordVisibility(),
                  ),
                ),
                const SizedBox(height: 12),

                // Bộ đánh giá độ mạnh mật khẩu mật mượt mà
                if (formState.password.isNotEmpty) ...[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: formState.strengthPercent,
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
                        'Độ mạnh: ${formState.strengthText}',
                        style: textTheme.bodySmall?.copyWith(color: strengthColor, fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      _buildRuleRow(label: 'Ít nhất 8 ký tự', isDone: formState.hasMin8Chars, textTheme: textTheme),
                      _buildRuleRow(label: 'Có chữ hoa và chữ thường', isDone: formState.hasUpperAndLower, textTheme: textTheme),
                      _buildRuleRow(label: 'Có ký tự đặc biệt (!@#...)', isDone: formState.hasSpecialChar, textTheme: textTheme),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // 4. Ô Xác nhận mật khẩu
                AuthTextField(
                  focusNode: _confirmPasswordFocusNode,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) => formNotifier.updateConfirmPassword(value),
                  errorText: formState.confirmPasswordError, // 🆕 Nhận thông báo lỗi động
                  isValid: formState.isValidConfirmPassword, // 🆕 Truyền trạng thái tích xanh
                  onSubmitted: (_) => _submitRegister(),
                  prefixIcon: Icons.lock_clock_outlined,
                  hintText: 'Xác nhận mật khẩu',
                  obscureText: formState.isConfirmPasswordObscured,
                  suffixIcon: IconButton(
                    icon: Icon(
                      formState.isConfirmPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textMuted,
                      size: 20,
                    ),
                    onPressed: () => formNotifier.toggleConfirmPasswordVisibility(),
                  ),
                ),
                const SizedBox(height: 24),

                // Điều khoản sử dụng
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    Text('Bằng cách đăng ký, bạn đồng ý với ', style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 13, height: 1.4)),
                    GestureDetector(
                      onTap: () {},
                      child: Text('Điều khoản dịch vụ', style: textTheme.bodySmall?.copyWith(color: AppColors.primaryGreen, fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                    Text(' và ', style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 13)),
                    GestureDetector(
                      onTap: () {},
                      child: Text('Chính sách bảo mật', style: textTheme.bodySmall?.copyWith(color: AppColors.primaryGreen, fontWeight: FontWeight.w600, fontSize: 13)),
                    ),
                    Text(' của chúng tôi.', style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 32),

                // Nút Tạo tài khoản
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonSecondary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                    onPressed: _submitRegister,
                    child: Text('Tạo tài khoản', style: textTheme.bodyLarge?.copyWith(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Đã có tài khoản? ', style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 14)),
                      GestureDetector(
                        onTap: () => context.pushReplacement(AppRoutes.login),
                        child: Text('Đăng nhập', style: textTheme.bodySmall?.copyWith(color: AppColors.primaryGreen, fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 💥 ĐIỀU HƯỚNG FOCUS THÔNG MINH KHI SUBMIT
  void _submitRegister() {
    // Kích hoạt quét lỗi toàn diện
    final isValid = ref.read(registerFormProvider.notifier).validateAll();

    if (!isValid) {
      final currentForm = ref.read(registerFormProvider);

      // Kiểm tra tuần tự từ trên xuống, lỗi ở đâu nhảy bàn phím đến đó ngay lập tức
      if (currentForm.nameError != null) {
        FocusScope.of(context).requestFocus(_nameFocusNode);
      } else if (currentForm.emailError != null) {
        FocusScope.of(context).requestFocus(_emailFocusNode);
      } else if (currentForm.passwordError != null) {
        FocusScope.of(context).requestFocus(_passwordFocusNode);
      } else if (currentForm.confirmPasswordError != null) {
        FocusScope.of(context).requestFocus(_confirmPasswordFocusNode);
      }
      return; // Khóa không cho đi tiếp
    }

    // Nếu mọi trường hợp đều xanh mượt, tiếp tục luồng hệ thống
    context.push(AppRoutes.verifyEmail);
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
          Text(label, style: textTheme.bodySmall?.copyWith(color: isDone ? AppColors.primaryGreen : AppColors.textMuted, fontSize: 13)),
        ],
      ),
    );
  }
}