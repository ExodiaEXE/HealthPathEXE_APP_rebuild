import 'package:flutter/material.dart';

enum TrackCategory {
  deNgu(title: 'Dễ ngủ', totalSounds: '12 âm thanh', icon: '🌙', baseColor: Color(0xFFE5DEFF), accentColor: Color(0xFF4C3E86)),
  tapTrung(title: 'Để tập trung', totalSounds: '8 âm thanh', icon: '🎯', baseColor: Color(0xFFFCE7D6), accentColor: Color(0xFF80461B)),
  thuGian(title: 'Thư giãn', totalSounds: '15 âm thanh', icon: '🧘', baseColor: Color(0xFFE0F4F1), accentColor: Color(0xFF1B6B60)),
  thienNhien(title: 'Thiên nhiên', totalSounds: '10 âm thanh', icon: '🍃', baseColor: Color(0xFFEAF5EA), accentColor: Color(0xFF2D6A4F));

  final String title;
  final String totalSounds;
  final String icon;
  final Color baseColor;    // Màu nền pastel làm sáng/mờ ảo nền sảnh đón
  final Color accentColor;  // Màu chữ chủ đạo đậm nét

  const TrackCategory({
    required this.title,
    required this.totalSounds,
    required this.icon,
    required this.baseColor,
    required this.accentColor,
  });
}

class SoundTrack {
  final String id;
  final String title;
  final TrackCategory category;
  final String icon;
  final String assetPath;
  final String durationText;

  const SoundTrack({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    required this.assetPath,
    required this.durationText,
  });
}