class AppAssets {
  // Định nghĩa hàm khởi tạo private để ngăn việc tạo instance của class này
  AppAssets._();

  // Khai báo đường dẫn ảnh dạng hằng số (constant)
  static const String _imagesPath = 'assets/images';

  static const String appLogo = '$_imagesPath/app_logo.png';
// Sau này có thêm ảnh khác, bạn chỉ cần khai báo thêm ở đây:
// static const String welcomeBackground = '$_imagesPath/welcome_bg.png';
}