import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import 'package:rebuild_healthapp/routes/app_router.dart';
import 'package:rebuild_healthapp/core/constants/app_assets.dart';

class AuthWelcomeScreen extends StatelessWidget {
  const AuthWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight, // Sử dụng màu nền hệ thống đã cấu hình
      body: Column(
        children: [
          // Nửa trên chứa Logo thương hiệu độc quyền dạng hình ảnh nghệ thuật
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              color: AppColors.textDark, // Đồng bộ khối màu tối phía trên bằng bảng màu hệ thống
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 🌟 THAY THẾ ICON BẰNG LOGO THƯƠNG HIỆU CHÍNH THỨC
                  Image.asset(
                    AppAssets.appLogo, // Gọi chuẩn Clean Code thông qua hằng số tập trung
                    height: 130,
                    width: 130,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Health Path',
                    style: textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Small steps, Big changes.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Nửa dưới chứa hệ thống các nút tương tác xác thực
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _WelcomeAuthButton(
                    icon: Icons.person_add_alt_1_outlined,
                    label: 'Tạo tài khoản',
                    onTap: () => context.push(AppRoutes.register),
                  ),
                  const SizedBox(height: 16),
                  _WelcomeAuthButton(
                    icon: Icons.login_rounded,
                    label: 'Đăng nhập',
                    onTap: () => context.push(AppRoutes.login),
                  ),

                  // Khối đường kẻ phân cách "hoặc" chuẩn UI phẳng
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.borderLight)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'hoặc',
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider(color: AppColors.borderLight)),
                      ],
                    ),
                  ),

                  _WelcomeAuthButton(
                    icon: Icons.g_mobiledata_rounded,
                    label: 'Tiếp tục với Google',
                    isGoogle: true,
                    onTap: () {
                      // Xử lý logic Google Sign-In tại đây
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// 🌟 ĐẠT CHUẨN CLEAN CODE: Tách biệt nút bấm thành một Private Component riêng biệt
class _WelcomeAuthButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isGoogle;

  const _WelcomeAuthButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isGoogle = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.cardLight, // Sử dụng màu thẻ đồng nhất nền sáng
          border: Border.all(color: AppColors.borderLight),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: AppColors.textDark,
              size: isGoogle ? 28 : 20,
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}