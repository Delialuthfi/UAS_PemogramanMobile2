import 'package:flutter/material.dart';

class CustomAnimations {
  // Fade In Animation
  static Widget fadeInAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
    );
  }

  // Slide In Animation from Top
  static Widget slideInFromTopAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 600),
    double offset = 50,
  }) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: Offset(0, -offset), end: Offset.zero),
      duration: duration,
      builder: (context, value, _) {
        return Transform.translate(
          offset: value,
          child: Opacity(
            opacity: (offset + value.dy) / offset,
            child: child,
          ),
        );
      },
    );
  }

  // Slide In Animation from Bottom
  static Widget slideInFromBottomAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 600),
    double offset = 50,
    int delayMs = 0,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: duration.inMilliseconds + delayMs),
      builder: (context, value, _) {
        final effectiveValue = (value * duration.inMilliseconds) / (duration.inMilliseconds + delayMs);
        if (effectiveValue < 0) return child;
        
        return Transform.translate(
          offset: Offset(0, offset * (1 - effectiveValue)),
          child: Opacity(
            opacity: effectiveValue > 0.1 ? effectiveValue : 0,
            child: child,
          ),
        );
      },
    );
  }

  // Scale Animation
  static Widget scaleAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    double begin = 0.8,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: begin, end: 1),
      duration: duration,
      builder: (context, value, _) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
    );
  }

  // Bounce Animation
  static Widget bounceAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 800),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      builder: (context, value, _) {
        final curve = Curves.elasticOut;
        final curvedValue = curve.transform(value);
        return Transform.translate(
          offset: Offset(0, -20 * curvedValue),
          child: child,
        );
      },
    );
  }

  // Card Elevation Animation on Hover
  static Widget elevationOnHoverAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    return MouseRegion(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 0),
        duration: duration,
        builder: (context, value, _) {
          return Transform.translate(
            offset: Offset(0, -value * 4),
            child: child,
          );
        },
      ),
    );
  }

  // Rotation Animation
  static Widget rotationAnimation({
    required Widget child,
    Duration duration = const Duration(seconds: 2),
    bool loop = true,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: loop ? 1 : 1),
      duration: duration,
      builder: (context, value, _) {
        return Transform.rotate(
          angle: value * 6.28,
          child: child,
        );
      },
    );
  }

  // Shimmer Loading Animation
  static Widget shimmerAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 2000),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      builder: (context, value, _) {
        return Opacity(
          opacity: 0.5 + (0.5 * value.abs()),
          child: child,
        );
      },
    );
  }

  // Pulse Animation
  static Widget pulseAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 1500),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1, end: 1.1),
      duration: duration,
      builder: (context, value, _) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
    );
  }
}
