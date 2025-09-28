import 'dart:math';
import 'package:flutter/material.dart';
import 'package:loading_arc/arc.dart';

class ArcAnimation extends StatefulWidget {
  const ArcAnimation({super.key});

  @override
  State<ArcAnimation> createState() => _ArcAnimationState();
}

class _ArcAnimationState extends State<ArcAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  // intilizing my Animation controller & Animation
  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _animation = Tween<double>(begin: 0.0, end: 1.5 * pi).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOutCubic,
      ),
    );
    super.initState();
  }

  // disposing animtion controller to prevent memory leaks!
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                // background arc with static "black54" color
                CustomPaint(
                  painter: MyArcPainter(animation: 1.5 * pi),
                  child: SizedBox(width: 200, height: 200),
                ),
                // progress arc with gradient!
                CustomPaint(
                  painter: MyArcPainter(
                    animation: _animation.value,
                    gradient: const LinearGradient(
                      colors: [
                        Colors.green,
                        Colors.yellow,
                        Colors.orange,
                        Colors.red,
                      ],
                    ),
                  ),
                  child: SizedBox(width: 200, height: 200),
                ),
                // percentage for calculating progress!
                Positioned(
                  child: Text(
                    "${((_animation.value / (1.5 * pi) * 100).toStringAsFixed(0))}%",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
