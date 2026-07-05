import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/routes/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2. Đọc cấu hình định tuyến từ Provider trung tâm
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Rebuild Health App',
      theme: AppTheme.lightTheme,

      // 🔥 THAY ĐỔI CỐT LÕI: Sử dụng routerConfig sạch sẽ thay cho cách gọi cũ
      routerConfig: router,

      debugShowCheckedModeBanner: false,
    );
  }
}