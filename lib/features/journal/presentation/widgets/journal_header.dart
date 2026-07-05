import 'package:flutter/material.dart';

class JournalHeader extends StatelessWidget {
  const JournalHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nhật ký của bạn',
          style: textTheme.labelMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Hôm nay bạn muốn \nghi lại điều gì?',
          style: textTheme.headlineLarge,
        ),
      ],
    );
  }
}