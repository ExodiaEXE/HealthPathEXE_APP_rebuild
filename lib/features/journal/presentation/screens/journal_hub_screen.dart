import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

// Import các widgets đã được bóc tách độc lập
import '../widgets/journal_header.dart';
import '../widgets/journal_quote_card.dart';
import '../widgets/gratitude_journal_card.dart';
import '../widgets/venting_space_card.dart';

class JournalHubScreen extends StatelessWidget {
  const JournalHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLobby,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          //padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🏷️ HEADER TIÊU ĐỀ CHÍNH
              const JournalHeader(),
              const SizedBox(height: 24),

              // 📜 BLOCK TRÍCH DẪN TRUYỀN CẢM HỨNG
              const JournalQuoteCard(),
              const SizedBox(height: 32),

              // 🗂️ TIÊU ĐỀ PHÂN KHU CHỌN LOẠI
              Text(
                'CHỌN LOẠI NHẬT KÝ',
                style: textTheme.titleSmall, // Giữ lại textTheme cục bộ cho tiêu đề phân mục ngắn
              ),
              const SizedBox(height: 16),

              // ☀️ CARD 1: NHẬT KÝ BIẾT ƠN
              const GratitudeJournalCard(),
              const SizedBox(height: 16),

              // 🌩️ CARD 2: KHÔNG GIAN XẢ STRESS
              const VentingSpaceCard(),
            ],
          ),
        ),
      ),
    );
  }
}