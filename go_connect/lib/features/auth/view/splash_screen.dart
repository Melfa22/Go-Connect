import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

import 'dart:math';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

 @override
void initState() {
  super.initState();

  _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  Future.delayed(const Duration(seconds: 3), () {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  });
}


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          /// Network background
          CustomPaint(
            size: MediaQuery.of(context).size,
            painter: _NetworkPainter(_controller),
          ),

          /// Foreground content
           Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: Tween(begin: 0.2, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
                    ),
                  ),
                  child: ScaleTransition(
                    scale: Tween(begin: 0.95, end: 1.05).animate(
                      CurvedAnimation(
                        parent: _controller,
                        curve: Curves.easeInCirc,
                      ),
                    ),
                    child: Text(
                      "Go Connect",
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  "Connect • Share • Experience",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Colors.white54),
                ),



                
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NetworkPainter extends CustomPainter {
  final Animation<double> animation;
  final Random _random = Random(42);
  final List<Offset> _points = [];

  _NetworkPainter(this.animation) : super(repaint: animation) {
    for (int i = 0; i < 30; i++) {
      _points.add(
        Offset(_random.nextDouble(), _random.nextDouble()),
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final pulse =
        (sin(animation.value * 2 * pi) + 1) / 2; // 0 → 1

    final linePaint = Paint()
      ..strokeWidth = 1
      ..color = const Color(0xFF9EFF00).withValues(alpha: .05 + pulse * 0.08);

    final dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withValues(alpha: .25);

    // Draw connections
    for (int i = 0; i < _points.length; i++) {
      for (int j = i + 1; j < _points.length; j++) {
        final p1 = _points[i];
        final p2 = _points[j];

        final dx = (p1.dx - p2.dx) * size.width;
        final dy = (p1.dy - p2.dy) * size.height;
        final distance = sqrt(dx * dx + dy * dy);

        if (distance < 160) {
          canvas.drawLine(
            Offset(p1.dx * size.width, p1.dy * size.height),
            Offset(p2.dx * size.width, p2.dy * size.height),
            linePaint,
          );
        }
      }
    }

    // Draw dots
    for (final p in _points) {
      canvas.drawCircle(
        Offset(p.dx * size.width, p.dy * size.height),
        2,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}