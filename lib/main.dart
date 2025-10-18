import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const AuraRideApp());
}

class AuraRideApp extends StatelessWidget {
  const AuraRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aura Ride',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00C2FF),
          brightness: Brightness.dark,
        ),
        textTheme: ThemeData.dark().textTheme,
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: _AuraPageTransitionsBuilder(),
            TargetPlatform.iOS: _AuraPageTransitionsBuilder(),
            TargetPlatform.macOS: _AuraPageTransitionsBuilder(),
            TargetPlatform.linux: _AuraPageTransitionsBuilder(),
            TargetPlatform.windows: _AuraPageTransitionsBuilder(),
          },
        ),
      ),
      home: const SplashScreen(),
      onGenerateRoute: (settings) => _buildRoute(settings),
    );
  }
}

PageRoute<void>? _buildRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashScreen.routeName:
      return _AnimatedPageRoute(page: const SplashScreen(), settings: settings);
    case LoginScreen.routeName:
      return _AnimatedPageRoute(page: const LoginScreen(), settings: settings);
    default:
      return null;
  }
}

class _AnimatedPageRoute extends PageRouteBuilder<void> {
  _AnimatedPageRoute({required Widget page, required RouteSettings settings})
    : super(
        settings: settings,
        transitionDuration: const Duration(milliseconds: 650),
        reverseTransitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return _buildAuraTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            child: child,
          );
        },
      );
}

class _AuraPageTransitionsBuilder extends PageTransitionsBuilder {
  const _AuraPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _buildAuraTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

Widget _buildAuraTransition({
  required Animation<double> animation,
  required Animation<double> secondaryAnimation,
  required Widget child,
}) {
  final curved = CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  final slide = Tween<Offset>(
    begin: const Offset(0, 0.08),
    end: Offset.zero,
  ).animate(curved);

  final fade = Tween<double>(begin: 0, end: 1).animate(curved);

  final outgoingSlide =
      Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.04)).animate(
        CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeOutQuad),
      );

  return SlideTransition(
    position: outgoingSlide,
    child: FadeTransition(
      opacity: fade,
      child: SlideTransition(position: slide, child: child),
    ),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 72),
              Column(
                children: [
                  Text(
                    'AURA',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 68,
                      letterSpacing: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -12),
                    child: Text(
                      'RIDE',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white.withValues(alpha: 0.92),
                            letterSpacing: 18,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 140,
                    height: 1.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0),
                          Colors.white.withValues(alpha: 0.45),
                          Colors.white.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Ride Anywhere Forever',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white70,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 42),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final t = _controller.value;
                    final rotation = t * 2 * math.pi;
                    final pulse = math.sin(rotation);
                    return Center(
                      child: AuraLogo(
                        outerRotation: rotation,
                        middleRotation: -rotation * 1.35,
                        innerRotation: rotation * 1.8,
                        pulse: pulse,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      _AnimatedPageRoute(
                        page: const LoginScreen(),
                        settings: const RouteSettings(
                          name: LoginScreen.routeName,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Let's Gooo",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.directions_car_filled_rounded),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class AuraLogo extends StatelessWidget {
  const AuraLogo({
    super.key,
    this.size = 240,
    required this.outerRotation,
    required this.middleRotation,
    required this.innerRotation,
    required this.pulse,
  });

  final double size;
  final double outerRotation;
  final double middleRotation;
  final double innerRotation;
  final double pulse;

  double _stroke(double base, double delta) => base * (1 + (pulse * delta));

  @override
  Widget build(BuildContext context) {
    final scale = 1 + (pulse * 0.04);
    final outerSize = size * 0.917;
    final middleSize = size * 0.792;
    final innerSize = size * 0.625;
    final glyphOffset = pulse * -(size * 0.025);

    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Transform.rotate(
              angle: outerRotation,
              child: _AuraRing(
                size: outerSize,
                colors: const <Color>[
                  Color(0xFF00C2FF),
                  Color(0xFF7B5DFF),
                  Color(0xFFFF5F6D),
                ],
                opacity: 0.28,
                strokeFraction: _stroke(0.16, 0.06),
                glowBlur: 50,
              ),
            ),
            Transform.rotate(
              angle: middleRotation,
              child: _AuraRing(
                size: middleSize,
                colors: const <Color>[
                  Color(0xFF2AF598),
                  Color(0xFF22E4AC),
                  Color(0xFFFF9F7C),
                ],
                opacity: 0.4,
                strokeFraction: _stroke(0.18, -0.05),
                glowBlur: 42,
              ),
            ),
            Transform.rotate(
              angle: innerRotation,
              child: _AuraRing(
                size: innerSize,
                colors: const <Color>[
                  Color(0xFF8F00FF),
                  Color(0xFF00DBDE),
                  Color(0xFFFF7A7A),
                ],
                opacity: 0.85,
                strokeFraction: _stroke(0.2, 0.08),
                glowBlur: 30,
              ),
            ),
            Transform.translate(
              offset: Offset(0, glyphOffset),
              child: Transform.rotate(
                angle: pulse * 0.2,
                child: const _CentralGlyph(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuraRing extends StatelessWidget {
  const _AuraRing({
    required this.size,
    required this.colors,
    required this.opacity,
    required this.strokeFraction,
    required this.glowBlur,
  });

  final double size;
  final List<Color> colors;
  final double opacity;
  final double strokeFraction;
  final double glowBlur;

  @override
  Widget build(BuildContext context) {
    final gradientColors = [
      for (final color in colors) color.withValues(alpha: opacity),
      colors.first.withValues(alpha: opacity),
    ];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: gradientColors,
          startAngle: -math.pi / 2,
          endAngle: 1.5 * math.pi,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.first.withValues(alpha: opacity * 0.4),
            blurRadius: glowBlur,
            spreadRadius: glowBlur * 0.25,
          ),
        ],
      ),
      child: Container(
        margin: EdgeInsets.all(size * strokeFraction),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black,
        ),
      ),
    );
  }
}

class _CentralGlyph extends StatelessWidget {
  const _CentralGlyph();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Color(0xFFFFC371), Color(0xFFFF5F6D)],
          begin: Alignment(-0.7, -0.7),
          end: Alignment(0.8, 0.8),
        ),
        boxShadow: [
          BoxShadow(color: Color(0x4DFF5F6D), blurRadius: 32, spreadRadius: 6),
        ],
      ),
      child: const Center(child: _RouteGlyph()),
    );
  }
}

class _RouteGlyph extends StatelessWidget {
  const _RouteGlyph();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: const Size.square(60), painter: _RoutePainter());
  }
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final routePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.12
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.8)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.55,
        size.width * 0.52,
        size.height * 0.6,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.68,
        size.width * 0.82,
        size.height * 0.25,
      );
    canvas.drawPath(path, routePaint);

    final stopPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.82, size.height * 0.25),
      size.width * 0.08,
      stopPaint,
    );

    final startPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.8),
      size.width * 0.06,
      startPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: AuraLogo(
                      size: 160,
                      outerRotation: 0,
                      middleRotation: 0,
                      innerRotation: 0,
                      pulse: 0,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Welcome back',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Let's get you in to Aura Ride",
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white54),
                  ),
                  const SizedBox(height: 32),
                  const _AuthTextField(
                    label: 'Your Email',
                    icon: Icons.mail_outlined,
                  ),
                  const SizedBox(height: 16),
                  const _AuthTextField(
                    label: 'Your Password',
                    icon: Icons.lock_outline,
                    obscureText: true,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: const [
                      Expanded(
                        child: Divider(color: Colors.white10, thickness: 1),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'or',
                          style: TextStyle(color: Colors.white38),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Colors.white10, thickness: 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const _SocialButton(
                    label: 'Sign In With Google',
                    icon: Icons.g_translate,
                  ),
                  const SizedBox(height: 14),
                  const _SocialButton(
                    label: 'Sign In With Biometrics',
                    icon: Icons.fingerprint_rounded,
                  ),
                  const SizedBox(height: 14),
                  const _SocialButton(
                    label: 'Sign In With Phone',
                    icon: Icons.phone_rounded,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(color: Colors.white54),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Sign up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.label,
    required this.icon,
    this.obscureText = false,
  });

  final String label;
  final IconData icon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.04),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.white12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.white38),
        ),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.08),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
            side: const BorderSide(color: Colors.white12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
