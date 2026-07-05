import 'package:flutter/material.dart';

class BreathingWaveCircle extends StatefulWidget {
  final Color themeColor;
  const BreathingWaveCircle({super.key, required this.themeColor});

  @override
  State<BreathingWaveCircle> createState() => _BreathingWaveCircleState();
}

class _BreathingWaveCircleState extends State<BreathingWaveCircle> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<String> _textAnimation;

  @override
  void initState() {
    super.initState();
    // Tổng chu kỳ Box Breathing thu gọn: 4s hít vào + 6s thở ra = 10 giây
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.5).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 40.0, // 40% thời gian = 4 giây đầu phóng to
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.5, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 60.0, // 60% thời gian = 6 giây sau thu nhỏ
      ),
    ]).animate(_controller);

    _textAnimation = TweenSequence<String>([
      TweenSequenceItem(tween: ConstantTween<String>('Hít vào...'), weight: 40.0),
      TweenSequenceItem(tween: ConstantTween<String>('Thở ra...'), weight: 60.0),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 240,
              height: 240,
              alignment: Alignment.center,
              child: Container(
                width: 150 * _scaleAnimation.value,
                height: 150 * _scaleAnimation.value,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Gradient khối mờ ảo 3D như ảnh mockup 2
                  gradient: RadialGradient(
                    colors: [
                      widget.themeColor.withValues(alpha: 0.3),
                      widget.themeColor.withValues(alpha: 0.7),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.themeColor.withValues(alpha: 0.25),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              _textAnimation.value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: widget.themeColor.withValues(alpha: 0.8), letterSpacing: 0.5),
            ),
          ],
        );
      },
    );
  }
}