import 'package:flutter/material.dart';
import '../../features/habit/domain/entities/habit.dart'; // Import enum MoodType

class MoodStyleConfig {
  final String title;
  final String emoji;
  final Color baseBackground;
  final Color activeBackground;
  final Color activeBorder;
  final Color textColor;

  const MoodStyleConfig({
    required this.title,
    required this.emoji,
    required this.baseBackground,
    required this.activeBackground,
    required this.activeBorder,
    required this.textColor,
  });

  // Sử dụng phương thức static factory để có thể gọi ở bất kỳ đâu trong app
  factory MoodStyleConfig.fromMood(MoodType mood) {
    switch (mood) {
      case MoodType.tired:
        return const MoodStyleConfig(
          title: 'Mệt',
          emoji: '😴',
          baseBackground: Color(0xFFF3F1F8),
          activeBackground: Color(0xFFEAE5F4),
          activeBorder: Color(0xFFD3C8E9),
          textColor: Color(0xFF4A4355),
        );
      case MoodType.ok:
        return const MoodStyleConfig(
          title: 'Ổn',
          emoji: '😊',
          baseBackground: Color(0xFFEDF7F4),
          activeBackground: Color(0xFFDBEDE6),
          activeBorder: Color(0xFF5CA37B),
          textColor: Color(0xFF2E4A3A),
        );
      case MoodType.excited:
        return const MoodStyleConfig(
          title: 'Hào hứng',
          emoji: '🔥',
          baseBackground: Color(0xFFFDF5EC),
          activeBackground: Color(0xFFFBEAD6),
          activeBorder: Color(0xFFEBBF8A),
          textColor: Color(0xFF5E462A),
        );
      default:
        return const MoodStyleConfig(
          title: '',
          emoji: '',
          baseBackground: Colors.white,
          activeBackground: Colors.white,
          activeBorder: Colors.transparent,
          textColor: Colors.black,
        );
    }
  }
}