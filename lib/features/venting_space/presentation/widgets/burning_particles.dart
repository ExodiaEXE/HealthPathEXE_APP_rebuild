import 'dart:math';
import 'package:flutter/material.dart';

class BurningParticles extends StatefulWidget {
  final VoidCallback onAnimationComplete;
  const BurningParticles({super.key, required this.onAnimationComplete});

  @override
  State<BurningParticles> createState() => _BurningParticlesState();
}

class _BurningParticlesState extends State<BurningParticles> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 4))..forward();

    // Tạo 60 hạt tàn tro bay ngẫu nhiên lên trên
    for (int i = 0; i < 60; i++) {
      _particles.add(Particle(
        x: _random.nextDouble() * 300 + 50,
        y: _random.nextDouble() * 200 + 300,
        radius: _random.nextDouble() * 3 + 1,
        speedY: _random.nextDouble() * 2 + 1,
        speedX: _random.nextDouble() * 1 - 0.5,
        opacity: _random.nextDouble() * 0.6 + 0.4,
      ));
    }

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete();
      }
    });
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
        // Cập nhật tọa độ hạt theo thời gian
        for (var p in _particles) {
          p.y -= p.speedY;
          p.x += p.speedX;
          p.opacity = max(0, p.opacity - 0.003);
        }
        return CustomPaint(
          painter: ParticlePainter(_particles),
          child: Container(),
        );
      },
    );
  }
}

class Particle {
  double x, y, radius, speedY, speedX, opacity;
  Particle({required this.x, required this.y, required this.radius, required this.speedY, required this.speedX, required this.opacity});
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (var p in particles) {
      // Màu tàn tro pha chút cam lửa ấm áp rực hồng
      paint.color = const Color(0xFFD4A373).withValues(alpha: p.opacity);
      canvas.drawCircle(Offset(p.x, p.y), p.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}