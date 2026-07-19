import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import 'package:rebuild_healthapp/routes/app_router.dart';

import '../providers/forgot_password_provider.dart';
import '../widgets/auth_text_field.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  late final FocusNode _emailFocusNode;
  late final FocusNode _otpFocusNode;
  // 🌟 1. Khai báo ScrollController để chủ động kiểm soát vị trí cuộn
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _emailFocusNode = FocusNode();
    _otpFocusNode = FocusNode();
    _scrollController = ScrollController();

    // 🌟 2. Lắng nghe Focus của ô OTP để tự động cuộn xuống dưới khi bàn phím bật lên
    _otpFocusNode.addListener(_scrollToBottomOnFocus);
  }

  @override
  void dispose() {
    _otpFocusNode.removeListener(_scrollToBottomOnFocus);
    _emailFocusNode.dispose();
    _otpFocusNode.dispose();
    _scrollController.dispose(); // Giải phóng bộ nhớ tránh rò rỉ (Memory leak)
    super.dispose();
  }

  void _scrollToBottomOnFocus() {
    if (_otpFocusNode.hasFocus) {
      // Đợi bàn phím chuẩn bị nhô lên trong khoảng vài miligiây rồi thực hiện cuộn kịch sàn mượt mà
      Future.delayed(const Duration(milliseconds: 150), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final uiState = ref.watch(forgotPasswordProvider);
    final notifier = ref.read(forgotPasswordProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    final bool isActionEnabled = uiState.isEmailSent ? uiState.isValidOtp : uiState.isValidEmail;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      resizeToAvoidBottomInset: true, // Giữ nguyên thuộc tính này để Scaffold co giãn khi có bàn phím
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
            controller: _scrollController, // 🌟 3. Gán ScrollController vào đây
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Quên mật khẩu',
                  style: textTheme.headlineLarge?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Icon(
                      uiState.isEmailSent ? Icons.mark_email_read_rounded : Icons.mail_rounded,
                      color: AppColors.primaryGreen,
                      size: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Text(
                    'Nhập email để nhận mã xác nhận đặt lại mật khẩu.',
                    style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),

                AuthTextField(
                  focusNode: _emailFocusNode,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.mail_outline_rounded,
                  hintText: 'minh.an@gmail.com',
                  errorText: uiState.emailError,
                  isValid: uiState.isValidEmail,
                  onChanged: (value) => notifier.updateEmail(value),
                  onSubmitted: (_) => _handlePrimaryAction(uiState),
                ),
                const SizedBox(height: 16),

                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: uiState.isEmailSent
                      ? Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.cardLight,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Email đã được gửi!',
                              style: textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textMuted,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                                children: [
                                  const TextSpan(text: 'Kiểm tra hộp thư '),
                                  TextSpan(
                                    text: uiState.email,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const TextSpan(text: ' và nhập mã xác thực.'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      _buildOtpSection(context, uiState, notifier, textTheme),
                      const SizedBox(height: 24),
                    ],
                  )
                      : const SizedBox.shrink(),
                ),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isActionEnabled ? AppColors.primaryGreen : AppColors.buttonSecondary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                    onPressed: uiState.isLoading ? null : () => _handlePrimaryAction(uiState),
                    child: uiState.isLoading
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          uiState.isEmailSent ? Icons.verified_user_rounded : Icons.send_rounded,
                          color: isActionEnabled ? Colors.white : AppColors.textDark,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          uiState.isEmailSent ? 'Xác thực mã OTP' : 'Gửi mã xác nhận',
                          style: textTheme.bodyLarge?.copyWith(
                            color: isActionEnabled ? Colors.white : AppColors.textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Không nhận được? ',
                        style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: (uiState.isLoading || (uiState.isEmailSent && uiState.countdownSeconds > 0))
                            ? null
                            : () => notifier.sendRecoveryEmail(),
                        child: Text(
                          'Gửi lại',
                          style: textTheme.bodySmall?.copyWith(
                            color: (uiState.isEmailSent && uiState.countdownSeconds > 0)
                                ? AppColors.textMuted
                                : AppColors.primaryGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpSection(
      BuildContext context,
      ForgotPasswordState uiState,
      ForgotPasswordNotifier notifier,
      TextTheme textTheme,
      ) {
    return Column(
      children: [
        Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                String char = '';
                if (uiState.otp.length > index) {
                  char = uiState.otp[index];
                }

                final bool isBoxFocused = _otpFocusNode.hasFocus && uiState.otp.length == index;

                return Container(
                  width: 48,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.cardLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: uiState.otpError != null
                          ? AppColors.errorRed
                          : (isBoxFocused ? AppColors.primaryGreen : AppColors.borderLight),
                      width: isBoxFocused ? 2 : 1.5,
                    ),
                  ),
                  child: Text(
                    char,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                );
              }),
            ),

            Positioned.fill(
              child: Opacity(
                opacity: 0.0,
                child: TextField(
                  focusNode: _otpFocusNode,
                  keyboardType: TextInputType.number,
                  // 🌟 4. CHÌA KHÓA VÀNG: scrollPadding ép Flutter đẩy thêm 160px khoảng trống bên dưới ô nhập
                  // Nhờ vậy, nút bấm Xác thực và phần đếm ngược thời gian sẽ luôn hiển thị trên bàn phím.
                  scrollPadding: const EdgeInsets.only(bottom: 160),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  onChanged: (value) {
                    notifier.updateOtp(value);
                    if (value.length == 6) {
                      _handlePrimaryAction(uiState);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
        if (uiState.otpError != null) ...[
          const SizedBox(height: 8),
          Text(
            uiState.otpError!,
            style: textTheme.bodySmall?.copyWith(color: AppColors.errorRed, fontWeight: FontWeight.w500),
          ),
        ],
        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Mã có hiệu lực trong ',
              style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 13),
            ),
            Text(
              uiState.formattedCountdown,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.primaryGreen,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Kiểm tra cả hộp thư spam nếu không thấy email.',
          style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void _handlePrimaryAction(ForgotPasswordState uiState) async {
    final notifier = ref.read(forgotPasswordProvider.notifier);

    if (!uiState.isEmailSent) {
      final success = await notifier.sendRecoveryEmail();
      if (success && mounted) {
        // 🌟 THAY ĐỔI TẠI ĐÂY:
        // Thay vì tự động nhảy vào ô OTP, ta ẩn bàn phím nhập email đi.
        // Màn hình sẽ hiển thị Banner thông báo gửi mail thành công một cách rõ ràng.
        FocusScope.of(context).unfocus();
      } else if (!success && mounted && ref.read(forgotPasswordProvider).emailError != null) {
        FocusScope.of(context).requestFocus(_emailFocusNode);
      }
    } else {
      final success = await notifier.verifyOtp();
      if (success && mounted) {
        context.push(AppRoutes.resetPassword);
      }
    }
  }
}