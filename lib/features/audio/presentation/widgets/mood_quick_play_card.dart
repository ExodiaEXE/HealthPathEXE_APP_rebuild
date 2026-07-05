import 'package:flutter/material.dart';
import '../../domain/entities/sound_track.dart';

class MoodQuickPlayCard extends StatelessWidget {
  final TrackCategory category;
  final VoidCallback onTap;

  const MoodQuickPlayCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: category.baseColor.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            // Blob hiệu ứng mờ ảo góc trên phải giống mockup
            Positioned(
              right: -10,
              top: -10,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: category.accentColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(category.icon, style: const TextStyle(fontSize: 28)),
                const SizedBox(height: 12),
                Text(category.title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: category.accentColor)),
                const SizedBox(height: 4),
                Text(category.totalSounds, style: TextStyle(fontSize: 12, color: category.accentColor.withValues(alpha: 0.7))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
