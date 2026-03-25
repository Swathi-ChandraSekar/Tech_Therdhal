import 'package:flutter/material.dart';
import 'dart:async';
import 'role_selection_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _fade;
  late Animation<double> _glow;

  static const Color logoBlue   = Color(0xFF0D47A1);
  static const Color logoOrange = Color(0xFFFF9800);
  static const Color logoGreen  = Color(0xFF2E7D32);
  static const Color offWhite   = Color(0xFFF9FAFB);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _scale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo),
    );

    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _glow = Tween<double>(begin: 20, end: 45).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.repeat(reverse: true);

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/roleSelection');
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
      body: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          children: [

            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF020617),
                    Color(0xFF0F172A),
                    Color(0xFF1E293B),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            AnimatedBuilder(
              animation: _glow,
              builder: (_, __) {
                return Container(
                  width: 280 + _glow.value,
                  height: 280 + _glow.value,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        logoBlue.withOpacity(0.35),
                        Colors.transparent,
                      ],
                    ),
                  ),
                );
              },
            ),

            FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: offWhite,
                        boxShadow: [
                          BoxShadow(
                            color: logoBlue.withOpacity(0.45),
                            blurRadius: 35,
                            spreadRadius: 6,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        "assets/images/app_logo.png",
                        width: 130,
                        height: 130,
                      ),
                    ),

                    const SizedBox(height: 30),

                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "TECH ",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: logoBlue,
                              letterSpacing: 3,
                            ),
                          ),
                          TextSpan(
                            text: "THER",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: logoOrange,
                              letterSpacing: 3,
                            ),
                          ),
                          TextSpan(
                            text: "DAL",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: logoGreen,
                              letterSpacing: 3,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Smart TECH, Smarter DECISIONS.",
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: 2,
                        color: offWhite.withOpacity(0.75),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
