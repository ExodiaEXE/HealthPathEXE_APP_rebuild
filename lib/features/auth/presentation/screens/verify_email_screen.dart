import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart'; // Đường dẫn import AppColors của bạn

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  late final TextEditingController _otpController;
  late final FocusNode _otpFocusNode;
  Timer? _countdownTimer;
  int _remainingSeconds = 272; // 4 phút 32 giây (4 * 60 + 32)

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
    _otpFocusNode = FocusNode();
    _startTimer();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _otpController.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  void _startTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _countdownTimer?.cancel();
        });
      }
    });
  }

  String _formatDuration(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  void _resendCode() {
    if (_remainingSeconds > 0) return;
    setState(() {
      _remainingSeconds = 272;
      _otpController.clear();
      _startTimer();
    });
    // Gọi hàm phục vụ logic API gửi lại mã OTP tại đây:
    // ref.read(authProvider.notifier).resendOtp();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userEmail = authState.email ?? 'minh.an@gmail.com';

    final textTheme = Theme.of(context).textTheme;
    final isOtpComplete = _otpController.text.length == 6;
    final isTimerExpired = _remainingSeconds == 0;

    return Scaffold(
      backgroundColor: AppColors.backgroundLobby, // Đồng bộ màu nền trạm xác thực
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: AppColors.cardBackground,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textMain, size: 18),
              onPressed: () => context.pop(),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => _otpFocusNode.unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Xác thực email',
                  style: textTheme.headlineLarge?.copyWith(
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                RichText(
                  text: TextSpan(
                    style: textTheme.bodyLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppColors.textMuted,
                      height: 1.5,
                    ),
                    children: [
                      const TextSpan(text: 'Mã xác thực đã được gửi đến '),
                      TextSpan(
                        text: userEmail,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textMain,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // ⚡ HÀNG Ô NHẬP OTP THÔNG MINH BẰNG STACK OVERLAY TEXTFIELD
                Stack(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        final otpText = _otpController.text;
                        final character = otpText.length > index ? otpText[index] : '';
                        final isFilled = character.isNotEmpty;
                        final isFocused = _otpFocusNode.hasFocus &&
                            (otpText.length == index || (otpText.length == 6 && index == 5));

                        return _buildOtpBox(
                          text: character,
                          isFilled: isFilled,
                          isFocused: isFocused,
                          textTheme: textTheme,
                        );
                      }),
                    ),
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0,
                        child: TextField(
                          controller: _otpController,
                          focusNode: _otpFocusNode,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          buildCounter: (context, {required currentLength, required isFocused, maxLength}) => null,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                          onChanged: (value) => setState(() {}),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // 🕒 THỜI GIAN ĐẾM NGƯỢC
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          style: textTheme.bodyLarge?.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: AppColors.textMuted,
                          ),
                          children: [
                            TextSpan(text: isTimerExpired ? 'Mã xác thực đã ' : 'Mã có hiệu lực trong '),
                            TextSpan(
                              text: isTimerExpired ? 'hết hạn' : _formatDuration(_remainingSeconds),
                              style: TextStyle(
                                color: isTimerExpired ? AppColors.errorRed : AppColors.primaryGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Kiểm tra cả hộp thư spam nếu không thấy email.',
                        style: textTheme.bodySmall, // Đồng bộ font chữ chú thích nhỏ
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // 🔘 NÚT XÁC NHẬN ĐỒNG BỘ THEO TRẠNG THÁI HỆ THỐNG
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isOtpComplete ? AppColors.primaryGreen : AppColors.buttonSecondary,
                      disabledBackgroundColor: AppColors.buttonSecondary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: (isOtpComplete && !isTimerExpired)
                        ? () {
                      final otpCode = _otpController.text;
                      // Logic kích hoạt nghiệp vụ xác thực tại đây
                    }
                        : null,
                    child: Text(
                      'Xác nhận',
                      style: textTheme.bodyLarge?.copyWith(
                        color: isOtpComplete ? Colors.white : AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 🔄 LUỒNG TÁI YÊU CẦU GỬI LẠI MÃ
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Không nhận được mã? ',
                        style: textTheme.bodyLarge?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: AppColors.textMuted,
                        ),
                      ),
                      GestureDetector(
                        onTap: isTimerExpired ? _resendCode : null,
                        child: Text(
                          'Gửi lại',
                          style: textTheme.bodyLarge?.copyWith(
                            fontSize: 14,
                            color: isTimerExpired ? AppColors.primaryGreen : AppColors.iconUnchecked,
                            decoration: isTimerExpired ? TextDecoration.underline : TextDecoration.none,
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

  // Thiết kế cấu trúc ô vuông hiển thị ký tự mã OTP
  Widget _buildOtpBox({
    required String text,
    required bool isFilled,
    required bool isFocused,
    required TextTheme textTheme,
  }) {
    return Container(
      width: 46,
      height: 64,
      decoration: BoxDecoration(
        color: isFilled ? AppColors.bgGreenLight : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused
              ? AppColors.primaryGreen
              : (isFilled ? AppColors.primaryGreen.withOpacity(0.4) : AppColors.borderLine),
          width: isFocused ? 2.0 : 1.5,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: textTheme.headlineLarge?.copyWith(
          fontSize: 22,
          color: AppColors.textMain,
        ),
      ),
    );
  }
}