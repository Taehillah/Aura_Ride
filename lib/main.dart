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

class RideSelectionScreen extends StatefulWidget {
  const RideSelectionScreen({super.key});
  static const routeName = '/ride';

  @override
  State<RideSelectionScreen> createState() => _RideSelectionScreenState();
}

class _RideSelectionScreenState extends State<RideSelectionScreen> {
  final List<_RideOptionData> _rideOptions = const [
    _RideOptionData(
      title: 'Executive',
      subtitle: '2 Seats • Quiet',
      priceLabel: 'R180',
      eta: '4 min',
      icon: Icons.electric_car_rounded,
    ),
    _RideOptionData(
      title: 'Premium',
      subtitle: '4 Seats • Comfort',
      priceLabel: 'R240',
      eta: '3 min',
      icon: Icons.local_taxi_rounded,
    ),
    _RideOptionData(
      title: 'Luxury XL',
      subtitle: '6 Seats • Lounge',
      priceLabel: 'R360',
      eta: '6 min',
      icon: Icons.airport_shuttle_rounded,
    ),
  ];

  int _selectedRide = 1;

  @override
  Widget build(BuildContext context) {
    final selectedRide = _rideOptions[_selectedRide];
    final tripMetrics = [
      _TripMetricData(
        icon: Icons.schedule_rounded,
        label: 'ETA',
        value: selectedRide.eta,
      ),
      const _TripMetricData(
        icon: Icons.route_rounded,
        label: 'Distance',
        value: '12.4 km',
      ),
      const _TripMetricData(
        icon: Icons.traffic_rounded,
        label: 'Traffic',
        value: 'Light',
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF03040A), Color(0xFF04060D), Color(0xFF020205)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 160),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _RideTopBar(),
                        const SizedBox(height: 24),
                        _NextRideCard(option: selectedRide),
                        const SizedBox(height: 32),
                        const _SectionHeader(
                          title: 'Route Overview',
                          subtitle: 'Double-check your pickup and drop-off',
                        ),
                        const SizedBox(height: 16),
                        const _LocationCards(),
                        const SizedBox(height: 26),
                        SizedBox(
                          height: 260,
                          child: const _RideMapPreview(),
                        ),
                        const SizedBox(height: 26),
                        _TripMetricsRow(metrics: tripMetrics),
                        const SizedBox(height: 32),
                        const _SectionHeader(
                          title: 'Choose Your Class',
                          subtitle: 'Every option includes elite drivers',
                        ),
                        const SizedBox(height: 18),
                        _RideOptionsPanel(
                          options: _rideOptions,
                          selectedIndex: _selectedRide,
                          onSelect: (index) => setState(() => _selectedRide = index),
                        ),
                        const SizedBox(height: 32),
                        const _SectionHeader(
                          title: 'Payment',
                          subtitle: 'Secure payments with encrypted storage',
                        ),
                        const SizedBox(height: 16),
                        const _PaymentMethodCard(),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 24,
                    child: SafeArea(
                      top: false,
                      child: _ReserveRideButton(option: selectedRide),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RideTopBar extends StatelessWidget {
  const _RideTopBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final greetingStyle = (theme.textTheme.titleLarge ?? const TextStyle())
        .merge(
          const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        );
    final subStyle = (theme.textTheme.bodySmall ?? const TextStyle()).merge(
      TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 13),
    );
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back, Sarah', style: greetingStyle),
            const SizedBox(height: 6),
            Row(
              children: [
                _BadgeChip(
                  icon: Icons.workspace_premium_rounded,
                  label: 'Aura Elite Member',
                ),
                const SizedBox(width: 10),
                Text('Concierge active • 24/7',
                    style: subStyle.copyWith(letterSpacing: 0.3)),
              ],
            ),
          ],
        ),
        const Spacer(),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withValues(alpha: 0.08),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: const Icon(Icons.person_outline_rounded, color: Colors.white),
        ),
      ],
    );
  }
}

class _NextRideCard extends StatelessWidget {
  const _NextRideCard({required this.option});

  final _RideOptionData option;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [Color(0xFF0A1724), Color(0xFF03080F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 34,
            offset: const Offset(0, 26),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _BadgeChip(
                icon: Icons.bolt_rounded,
                label: 'Quickest Route Ready',
              ),
              const Spacer(),
              Row(
                children: [
                  Icon(Icons.schedule_rounded,
                      color: Colors.white.withValues(alpha: 0.8), size: 18),
                  const SizedBox(width: 6),
                  Text(option.eta,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'City Centre → Ocean View Hotel',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Your ${option.title.toLowerCase()} driver will arrive shortly after confirmation.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.credit_card, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      option.priceLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                child: Row(
                  children: [
                    Icon(Icons.wifi_tethering_rounded,
                        color: Colors.white.withValues(alpha: 0.9), size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'In-car Wi‑Fi',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: (theme.textTheme.titleMedium ?? const TextStyle()).merge(
            const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: (theme.textTheme.bodySmall ?? const TextStyle()).merge(
            TextStyle(color: Colors.white.withValues(alpha: 0.58)),
          ),
        ),
      ],
    );
  }
}

class _ReserveRideButton extends StatelessWidget {
  const _ReserveRideButton({required this.option});

  final _RideOptionData option;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00C2FF),
          foregroundColor: const Color(0xFF0B1B26),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_clock_rounded),
            const SizedBox(width: 12),
            Text(
              'Reserve ${option.title}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(width: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.black.withValues(alpha: 0.08),
              ),
              child: Text(
                option.priceLabel,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _TripMetricsRow extends StatelessWidget {
  const _TripMetricsRow({required this.metrics});

  final List<_TripMetricData> metrics;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < metrics.length; i++) ...[
          Expanded(child: _TripMetricCard(metric: metrics[i])),
          if (i != metrics.length - 1) const SizedBox(width: 14),
        ],
      ],
    );
  }
}

class _TripMetricCard extends StatelessWidget {
  const _TripMetricCard({required this.metric});

  final _TripMetricData metric;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.09),
              border:
                  Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Icon(metric.icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  metric.label.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.4,
                    color: Colors.white54,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  metric.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationCards extends StatelessWidget {
  const _LocationCards();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: Column(
        children: const [
          _RoutePointRow(
            icon: Icons.navigation_rounded,
            iconBackground: Color(0xFF0AD4FF),
            headline: 'Pickup',
            addressLineOne: 'Broadway Cinemas',
            addressLineTwo: 'Coimbatore, Tamil Nadu',
          ),
          SizedBox(height: 22),
          Divider(color: Colors.white10, height: 1),
          SizedBox(height: 22),
          _RoutePointRow(
            icon: Icons.place_rounded,
            iconBackground: Color(0xFFFC00FF),
            headline: 'Drop-off',
            addressLineOne: 'Ocean View Hotel',
            addressLineTwo: '324 Harbour Street, Coimbatore',
          ),
        ],
      ),
    );
  }
}

class _RoutePointRow extends StatelessWidget {
  const _RoutePointRow({
    required this.icon,
    required this.iconBackground,
    required this.headline,
    required this.addressLineOne,
    required this.addressLineTwo,
  });

  final IconData icon;
  final Color iconBackground;
  final String headline;
  final String addressLineOne;
  final String addressLineTwo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                iconBackground,
                iconBackground.withValues(alpha: 0.65),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Icon(
            icon,
            color: Colors.black.withValues(alpha: 0.8),
            size: 24,
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                headline.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white54,
                  letterSpacing: 1.4,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                addressLineOne,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                addressLineTwo,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white.withValues(alpha: 0.08),
          ),
          child: Row(
            children: const [
              Icon(Icons.edit_location_alt_rounded,
                  color: Colors.white70, size: 16),
              SizedBox(width: 6),
              Text(
                'Edit',
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ],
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

class _RideOptionData {
  const _RideOptionData({
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.eta,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String priceLabel;
  final String eta;
  final IconData icon;
}

class _TripMetricData {
  const _TripMetricData({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

class _RideOptionsPanel extends StatelessWidget {
  const _RideOptionsPanel({
    required this.options,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<_RideOptionData> options;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 156,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemBuilder: (context, index) {
          final option = options[index];
          final selected = index == selectedIndex;
          return SizedBox(
            width: 172,
            child: _RideOptionCard(
              option: option,
              selected: selected,
              onTap: () => onSelect(index),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemCount: options.length,
      ),
    );
  }
}

class _RideOptionCard extends StatelessWidget {
  const _RideOptionCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _RideOptionData option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final background = selected
        ? const LinearGradient(
            colors: [Color(0xFF00DBDE), Color(0xFF00C2FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : null;
    final baseColor = selected
        ? Colors.black.withValues(alpha: 0.15)
        : Colors.white.withValues(alpha: 0.05);
    final borderColor = selected
        ? Colors.white.withValues(alpha: 0.5)
        : Colors.white.withValues(alpha: 0.08);
    final textColor = selected ? Colors.black87 : Colors.white.withValues(alpha: 0.85);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: background == null ? baseColor : null,
          gradient: background,
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: selected ? 0.35 : 0.22),
              blurRadius: selected ? 36 : 18,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? Colors.white.withValues(alpha: 0.2)
                    : Colors.white.withValues(alpha: 0.08),
              ),
              child: Icon(
                option.icon,
                color: selected ? Colors.black87 : Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              option.title,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              option.subtitle,
              style: TextStyle(
                color: textColor.withValues(alpha: selected ? 0.78 : 0.65),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: selected
                        ? Colors.black.withValues(alpha: 0.08)
                        : Colors.white.withValues(alpha: 0.08),
                  ),
                  child: Text(
                    option.priceLabel,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 16,
                      color:
                          textColor.withValues(alpha: selected ? 0.75 : 0.6),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      option.eta,
                      style: TextStyle(
                        color: textColor.withValues(alpha: selected ? 0.9 : 0.7),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.32),
            blurRadius: 32,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [Color(0xFF00DBDE), Color(0xFFFC00FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.credit_card, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Platinum Amex',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    letterSpacing: 0.6,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '•••• 7284 · Exp 08/28',
                  style: TextStyle(
                    color: Colors.white60,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF00C2FF),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            child: const Text('Manage'),
          ),
        ],
      ),
    );
  }
}
