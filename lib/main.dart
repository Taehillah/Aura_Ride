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
    case SignupScreen.routeName:
      return _AnimatedPageRoute(page: const SignupScreen(), settings: settings);
    case RideSelectionScreen.routeName:
      return _AnimatedPageRoute(
        page: const RideSelectionScreen(),
        settings: settings,
      );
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

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headlineStyle =
        (theme.textTheme.displaySmall ?? const TextStyle()).merge(
      const TextStyle(
        fontSize: 56,
        fontWeight: FontWeight.w700,
        letterSpacing: 12,
        height: 1.02,
        color: Colors.white,
      ),
    );
    final subHeadlineStyle =
        (theme.textTheme.headlineSmall ?? const TextStyle()).merge(
      TextStyle(
        fontSize: 30,
        letterSpacing: 14,
        fontWeight: FontWeight.w300,
        color: Colors.white.withValues(alpha: 0.78),
      ),
    );
    final straplineStyle =
        (theme.textTheme.titleMedium ?? const TextStyle()).merge(
      TextStyle(
        fontSize: 16,
        letterSpacing: 1.3,
        fontWeight: FontWeight.w500,
        color: Colors.white.withValues(alpha: 0.72),
      ),
    );
    final badgeStyle =
        (theme.textTheme.labelSmall ?? const TextStyle()).merge(
      TextStyle(
        letterSpacing: 0.7,
        fontWeight: FontWeight.w600,
        color: Colors.white.withValues(alpha: 0.75),
      ),
    );

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF050815), Color(0xFF010204)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.white.withValues(alpha: 0.06),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Text('PREMIUM MOBILITY', style: badgeStyle),
                  ),
                ),
                const SizedBox(height: 52),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(text: 'AURA\n', style: headlineStyle),
                      TextSpan(text: 'R I D E', style: subHeadlineStyle),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: 150,
                  height: 1.8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0),
                        Colors.white.withValues(alpha: 0.4),
                        Colors.white.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Effortless journeys for modern explorers',
                  textAlign: TextAlign.center,
                  style: straplineStyle,
                ),
                const SizedBox(height: 36),
                Expanded(
                  child: Center(
                    child: AuraLogo(
                      size: 130,
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(LoginScreen.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C2FF),
                      foregroundColor: const Color(0xFF0B1B26),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Enter Aura Ride'),
                        SizedBox(width: 12),
                        Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuraLogo extends StatelessWidget {
  const AuraLogo({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  Color(0xFFE0F2FF),
                  Color(0xFFCDE8FF),
                  Color(0xFF9FD7FF),
                ],
                center: Alignment(-0.25, -0.35),
                radius: 0.95,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C2FF).withValues(alpha: 0.35),
                  blurRadius: size * 0.28,
                  offset: Offset(0, size * 0.18),
                ),
              ],
            ),
          ),
          Container(
            width: size * 0.78,
            height: size * 0.78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF142332),
                  Color(0xFF0A121C),
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.12),
                width: size * 0.015,
              ),
            ),
          ),
          Container(
            width: size * 0.42,
            height: size * 0.42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color(0xFF0C1925),
                  Color(0xFF050B12),
                ],
                radius: 0.92,
              ),
            ),
          ),
          Icon(
            Icons.navigation_rounded,
            size: size * 0.44,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';

  void _goToRide(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(RideSelectionScreen.routeName);
  }

  void _goToSignup(BuildContext context) {
    Navigator.of(context).pushNamed(SignupScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle =
        (theme.textTheme.headlineSmall ?? const TextStyle()).merge(
      const TextStyle(
        fontSize: 26,
        letterSpacing: 0.6,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    );
    final subtitleStyle =
        (theme.textTheme.bodyLarge ?? const TextStyle()).merge(
      TextStyle(
        color: Colors.white.withValues(alpha: 0.72),
        fontSize: 15,
        height: 1.5,
      ),
    );
    final supportStyle =
        (theme.textTheme.bodySmall ?? const TextStyle()).merge(
      TextStyle(
        color: Colors.white.withValues(alpha: 0.45),
        letterSpacing: 0.5,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      Center(child: AuraLogo(size: 120)),
                      const SizedBox(height: 28),
                      Text(
                        'Welcome back, Explorer',
                        style: titleStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Sign in with the credentials linked to your Aura account to continue booking premium rides.',
                        style: subtitleStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 36),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          color: Colors.white.withValues(alpha: 0.06),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 38,
                              offset: const Offset(0, 22),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const _AuthTextField(
                              label: 'Your Email',
                              icon: Icons.mail_outlined,
                            ),
                            const SizedBox(height: 18),
                            const _AuthTextField(
                              label: 'Your Password',
                              icon: Icons.lock_outline,
                              obscureText: true,
                            ),
                            const SizedBox(height: 26),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => _goToRide(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00C2FF),
                                  foregroundColor: const Color(0xFF0B1B26),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 18,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Continue',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Need assistance? Reach our concierge team at concierge@auraride.app',
                        style: supportStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      TextButton(
                        onPressed: () => _goToSignup(context),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF00C2FF),
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: const Text('New to Aura? Create your account'),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  static const routeName = '/signup';

  void _completeSignup(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(RideSelectionScreen.routeName);
  }

  void _goToLogin(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle =
        (theme.textTheme.headlineSmall ?? const TextStyle()).merge(
      const TextStyle(
        fontSize: 26,
        letterSpacing: 0.6,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    );
    final subtitleStyle =
        (theme.textTheme.bodyLarge ?? const TextStyle()).merge(
      TextStyle(
        color: Colors.white.withValues(alpha: 0.72),
        fontSize: 15,
        height: 1.5,
      ),
    );
    final supportStyle =
        (theme.textTheme.bodySmall ?? const TextStyle()).merge(
      TextStyle(
        color: Colors.white.withValues(alpha: 0.45),
        letterSpacing: 0.5,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      Center(child: AuraLogo(size: 110)),
                      const SizedBox(height: 28),
                      Text(
                        'Create your Aura account',
                        style: titleStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Join the Aura membership to unlock elevated rides, tailored routes, and concierge support.',
                        style: subtitleStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 36),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          color: Colors.white.withValues(alpha: 0.06),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 38,
                              offset: const Offset(0, 22),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const _AuthTextField(
                              label: 'Full Name',
                              icon: Icons.person_outline_rounded,
                            ),
                            const SizedBox(height: 18),
                            const _AuthTextField(
                              label: 'Email Address',
                              icon: Icons.mail_outlined,
                            ),
                            const SizedBox(height: 18),
                            const _AuthTextField(
                              label: 'Phone Number',
                              icon: Icons.phone_rounded,
                            ),
                            const SizedBox(height: 18),
                            const _AuthTextField(
                              label: 'Password',
                              icon: Icons.lock_outline,
                              obscureText: true,
                            ),
                            const SizedBox(height: 18),
                            const _AuthTextField(
                              label: 'Confirm Password',
                              icon: Icons.verified_user_outlined,
                              obscureText: true,
                            ),
                            const SizedBox(height: 22),
                            Text(
                              'By continuing you agree to Aura’s Membership Terms and Privacy Policy.',
                              style: supportStyle.copyWith(
                                color: Colors.white.withValues(alpha: 0.55),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => _completeSignup(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00C2FF),
                                  foregroundColor: const Color(0xFF0B1B26),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 18,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Create Account',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Already a member? Sign in with your existing Aura credentials to continue.',
                        style: supportStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      TextButton(
                        onPressed: () => _goToLogin(context),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF00C2FF),
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: const Text('Back to Sign in'),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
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
        prefixIcon: Icon(icon, color: Colors.white60),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.08),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.22)),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }
}

class RideSelectionScreen extends StatelessWidget {
  const RideSelectionScreen({super.key});
  static const routeName = '/ride';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF040404), Color(0xFF0E0E0E)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _RideHeader(),
                const SizedBox(height: 18),
                const _LocationCards(),
                const SizedBox(height: 24),
                const Expanded(child: _RideMapPreview()),
                const SizedBox(height: 24),
                const _RideOptionsPanel(),
                const SizedBox(height: 20),
                const _PaymentMethodCard(),
                const SizedBox(height: 24),
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C2FF),
                      foregroundColor: const Color(0xFF0B1B26),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text('Reserve Ride'),
                        SizedBox(width: 12),
                        Icon(Icons.directions_car_filled_rounded),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RideHeader extends StatelessWidget {
  const _RideHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle =
        (theme.textTheme.headlineSmall ?? const TextStyle()).merge(
      const TextStyle(
        color: Colors.white,
        fontSize: 24,
        letterSpacing: 0.8,
        fontWeight: FontWeight.w600,
      ),
    );
    final subtitleStyle =
        (theme.textTheme.bodyMedium ?? const TextStyle()).merge(
      TextStyle(
        color: Colors.white.withValues(alpha: 0.65),
        fontSize: 14,
        letterSpacing: 0.4,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Plan Your Journey', style: titleStyle),
        const SizedBox(height: 6),
        Text(
          'Review pickup, destination, and ride preference below.',
          style: subtitleStyle,
        ),
      ],
    );
  }
}

class _LocationCards extends StatelessWidget {
  const _LocationCards();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          children: const [
            _LocationTile(
              icon: Icons.navigation_rounded,
              iconColor: Color(0xFF111827),
              backgroundColor: Color(0xFFE0F2FF),
              headline: 'Pickup',
              address: 'Broadway Cinemas, Coimbatore',
            ),
            SizedBox(height: 14),
            _LocationTile(
              icon: Icons.place_rounded,
              iconColor: Color(0xFFE0F2FF),
              backgroundColor: Color(0x33111827),
              headline: 'Drop Off',
              address: '324×23z Prozone Mall, Coimbatore',
            ),
          ],
        ),
        Positioned(
          left: 32,
          top: 52,
          bottom: 52,
          child: Container(
            width: 2,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0),
                  Colors.white.withValues(alpha: 0.45),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: 24,
          top: 28,
          child: _LocationDot(
            diameter: 8,
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
        Positioned(
          left: 24,
          bottom: 28,
          child: _LocationDot(diameter: 10, color: const Color(0xFF00DBDE)),
        ),
      ],
    );
  }
}

class _LocationTile extends StatelessWidget {
  const _LocationTile({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.headline,
    required this.address,
  });

  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String headline;
  final String address;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withValues(alpha: 0.04),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 26,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: backgroundColor,
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  headline.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  address,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz_rounded, color: Colors.white38),
        ],
      ),
    );
  }
}

class _LocationDot extends StatelessWidget {
  const _LocationDot({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}

class _RideMapPreview extends StatelessWidget {
  const _RideMapPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF151515), Color(0xFF070707)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 30,
            offset: const Offset(0, 26),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          children: const [
            Positioned.fill(child: CustomPaint(painter: _RideMapPainter())),
            _MapLabel(
              alignment: Alignment(0.35, -0.55),
              label: 'Destination',
              icon: Icons.flag_circle_rounded,
            ),
            _MapLabel(
              alignment: Alignment(-0.35, 0.55),
              label: 'Your Location',
              icon: Icons.radio_button_checked_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _MapLabel extends StatelessWidget {
  const _MapLabel({
    required this.alignment,
    required this.label,
    required this.icon,
  });

  final Alignment alignment;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.08),
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _RideMapPainter extends CustomPainter {
  const _RideMapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final blocks = [
      _MapBlock(
        center: Offset(size.width * 0.25, size.height * 0.2),
        width: size.width * 0.32,
        height: size.width * 0.22,
        angle: -0.35,
        opacity: 0.35,
      ),
      _MapBlock(
        center: Offset(size.width * 0.68, size.height * 0.18),
        width: size.width * 0.28,
        height: size.width * 0.2,
        angle: 0.4,
        opacity: 0.28,
      ),
      _MapBlock(
        center: Offset(size.width * 0.78, size.height * 0.62),
        width: size.width * 0.32,
        height: size.width * 0.26,
        angle: 0.86,
        opacity: 0.33,
      ),
      _MapBlock(
        center: Offset(size.width * 0.28, size.height * 0.68),
        width: size.width * 0.36,
        height: size.width * 0.26,
        angle: -0.6,
        opacity: 0.25,
      ),
      _MapBlock(
        center: Offset(size.width * 0.52, size.height * 0.45),
        width: size.width * 0.22,
        height: size.width * 0.2,
        angle: 0.2,
        opacity: 0.3,
      ),
    ];

    for (final block in blocks) {
      block.draw(canvas);
    }

    final start = Offset(size.width * 0.28, size.height * 0.72);
    final mid2 = Offset(size.width * 0.58, size.height * 0.54);
    final end = Offset(size.width * 0.68, size.height * 0.28);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        size.width * 0.34,
        size.height * 0.6,
        size.width * 0.52,
        size.height * 0.64,
        mid2.dx,
        mid2.dy,
      )
      ..quadraticBezierTo(
        size.width * 0.74,
        size.height * 0.42,
        end.dx,
        end.dy,
      );

    final glowPaint = Paint()
      ..color = const Color(0xFF00DBDE).withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);

    canvas.drawPath(path, glowPaint);

    final routePaint = Paint()
      ..shader =
          const LinearGradient(
            colors: [Color(0xFF00DBDE), Color(0xFF00C2FF), Color(0xFFFC00FF)],
          ).createShader(
            Rect.fromLTWH(
              size.width * 0.2,
              size.height * 0.2,
              size.width * 0.5,
              size.height * 0.5,
            ),
          )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, routePaint);

    final pathMetric = path.computeMetrics().first;
    for (final t in [0.35, 0.7]) {
      final tangent = pathMetric.getTangentForOffset(pathMetric.length * t);
      if (tangent == null) continue;
      canvas.save();
      canvas.translate(tangent.position.dx, tangent.position.dy);
      canvas.rotate(tangent.angle);
      final carRect = Rect.fromCenter(
        center: Offset.zero,
        width: 28,
        height: 16,
      );
      final carPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.92)
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndRadius(carRect, const Radius.circular(6)),
        carPaint,
      );
      final windowPaint = Paint()
        ..color = const Color(0xFF0D0D0D).withValues(alpha: 0.9);
      final windowRect = Rect.fromCenter(
        center: Offset(0, -1),
        width: 16,
        height: 6,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(windowRect, const Radius.circular(3)),
        windowPaint,
      );
      canvas.restore();
    }

    final nodePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(end, 11, nodePaint);
    canvas.drawCircle(
      end,
      18,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    final startPaint = Paint()..color = Colors.white.withValues(alpha: 0.6);
    canvas.drawCircle(start, 9, startPaint);
    canvas.drawCircle(
      start,
      15,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapBlock {
  _MapBlock({
    required this.center,
    required this.width,
    required this.height,
    required this.angle,
    required this.opacity,
  });

  final Offset center;
  final double width;
  final double height;
  final double angle;
  final double opacity;

  void draw(Canvas canvas) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    final rect = Rect.fromCenter(
      center: Offset.zero,
      width: width,
      height: height,
    );
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06 * opacity + 0.06)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(28)),
      paint,
    );
    canvas.restore();
  }
}

class _RideOptionsPanel extends StatelessWidget {
  const _RideOptionsPanel();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: Row(
        children: const [
          Expanded(
            child: _RideOptionCard(
              title: 'Diamond',
              subtitle: '2 Seater',
              price: 'R500',
              featured: false,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: _RideOptionCard(
              title: 'Premium',
              subtitle: '4 Seater',
              price: 'R200',
              featured: true,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: _RideOptionCard(
              title: 'Diamond',
              subtitle: '6 Seater',
              price: 'R600',
              featured: false,
            ),
          ),
        ],
      ),
    );
  }
}

class _RideOptionCard extends StatelessWidget {
  const _RideOptionCard({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.featured,
  });

  final String title;
  final String subtitle;
  final String price;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final background = featured
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.white.withValues(alpha: 0.04);
    final borderColor = featured
        ? Colors.white.withValues(alpha: 0.24)
        : Colors.white.withValues(alpha: 0.08);
    final textColor = featured ? Colors.white : Colors.white70;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: background,
        border: Border.all(color: borderColor),
        boxShadow: featured
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 32,
                  offset: const Offset(0, 18),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 18,
                  offset: const Offset(0, 12),
                ),
              ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_filled_rounded,
            color: textColor,
            size: featured ? 40 : 30,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: featured
                  ? Colors.white.withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.08),
            ),
            child: Text(
              price,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF00DBDE), Color(0xFFFC00FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.credit_card, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Payment Method',
                  style: TextStyle(color: Colors.white54, letterSpacing: 1.1),
                ),
                SizedBox(height: 6),
                Text(
                  'Credit Card',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.expand_more_rounded, color: Colors.white54),
        ],
      ),
    );
  }
}
