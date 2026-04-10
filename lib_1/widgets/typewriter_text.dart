import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;
  final Curve curve;
  final VoidCallback? onComplete;

  const TypewriterText({
    required this.text,
    required this.style,
    this.duration = const Duration(milliseconds: 2000),
    this.curve = Curves.easeInOut,
    this.onComplete,
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: widget.text.length.toDouble())
        .animate(CurvedAnimation(parent: _controller, curve: widget.curve));

    _controller.forward().then((_) {
      widget.onComplete?.call();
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
      animation: _animation,
      builder: (context, child) {
        final charCount = _animation.value.toInt();
        final displayText = widget.text.substring(0, charCount);
        
        return Text(
          displayText,
          style: widget.style,
        );
      },
    );
  }
}

class CyclingText extends StatefulWidget {
  final List<String> texts;
  final TextStyle style;
  final Duration displayDuration;
  final Duration transitionDuration;

  const CyclingText({
    required this.texts,
    required this.style,
    this.displayDuration = const Duration(seconds: 3),
    this.transitionDuration = const Duration(milliseconds: 500),
  });

  @override
  State<CyclingText> createState() => _CyclingTextState();
}

class _CyclingTextState extends State<CyclingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.transitionDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _startCycle();
  }

  void _startCycle() async {
    while (mounted) {
      await Future.delayed(widget.displayDuration);
      if (mounted) {
        await _controller.forward();
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.texts.length;
        });
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Text(
        widget.texts[_currentIndex],
        style: widget.style,
      ),
    );
  }
}
