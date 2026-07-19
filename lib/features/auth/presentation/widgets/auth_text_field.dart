import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AuthTextField extends StatefulWidget {
  final IconData prefixIcon;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? errorText;
  final Color? borderColor;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final TextInputType? keyboardType;
  final bool isValid; // 🆕 Thuộc tính nhận biết trạng thái đúng để hiển thị tích xanh

  const AuthTextField({
    super.key,
    required this.prefixIcon,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.errorText,
    this.borderColor,
    this.onChanged,
    this.focusNode,
    this.textInputAction,
    this.onSubmitted,
    this.autofocus = false,
    this.keyboardType,
    this.isValid = false, // Mặc định là chưa valid
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    // Lắng nghe sự kiện Focus để thay đổi màu viền active
    widget.focusNode?.addListener(_onFocusChange);
    _isFocused = widget.focusNode?.hasFocus ?? false;
  }

  @override
  void didUpdateWidget(covariant AuthTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Cập nhật listener nếu FocusNode thay đổi
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode?.removeListener(_onFocusChange);
      widget.focusNode?.addListener(_onFocusChange);
      _isFocused = widget.focusNode?.hasFocus ?? false;
    }
  }

  @override
  void dispose() {
    widget.focusNode?.removeListener(_onFocusChange);
    super.dispose();
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = widget.focusNode?.hasFocus ?? false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // 🔥 Xử lý thứ tự ưu tiên hiển thị màu sắc của Border: Lỗi (Đỏ) -> Đang gõ (Xanh Active) -> Mặc định
    Color currentBorderColor = Colors.transparent;
    double borderWidth = 1.5;

    if (widget.errorText != null) {
      currentBorderColor = AppColors.errorRed;
      borderWidth = 1.5;
    } else if (_isFocused) {
      currentBorderColor = AppColors.primaryGreen; // Active Border khi đang điền form
      borderWidth = 2.0; // Làm viền dày hơn một chút để tạo độ khối nổi bật
    } else {
      currentBorderColor = widget.borderColor ?? Colors.transparent;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: currentBorderColor,
              width: borderWidth,
            ),
          ),
          child: TextField(
            focusNode: widget.focusNode,
            textInputAction: widget.textInputAction,
            onSubmitted: widget.onSubmitted,
            autofocus: widget.autofocus,
            keyboardType: widget.keyboardType,
            obscureText: widget.obscureText,
            onChanged: widget.onChanged,
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.textDark,
              fontWeight: FontWeight.normal,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(
                widget.prefixIcon,
                color: widget.errorText != null ? AppColors.errorRed : AppColors.textMuted,
                size: 22,
              ),
              // 🆕 Thiết kế cụm Suffix thông minh: Ghép hàng ngang tích xanh + nút ẩn hiện mật khẩu (nếu có)
              suffixIcon: widget.isValid || widget.suffixIcon != null
                  ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (widget.isValid)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primaryGreen,
                      size: 20,
                    ),
                  if (widget.suffixIcon != null) ...[
                    const SizedBox(width: 6),
                    widget.suffixIcon!,
                  ],
                  const SizedBox(width: 12), // Tạo khoảng cách đệm cuối form nhìn cho thoáng
                ],
              )
                  : null,
              hintText: widget.hintText,
              hintStyle: textTheme.labelMedium?.copyWith(
                color: AppColors.textMuted.withOpacity(0.5),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            ),
          ),
        ),
        if (widget.errorText != null) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              widget.errorText!,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.errorRed,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}