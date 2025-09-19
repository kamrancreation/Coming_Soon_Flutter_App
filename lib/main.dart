import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));
  runApp(const ComingSoonApp());
}

class ComingSoonApp extends StatelessWidget {
  const ComingSoonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coming Soon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF38BDF8), brightness: Brightness.dark),
        fontFamily: 'SF Pro', // optional; remove if not available
      ),
      home: const ComingSoonPage(),
    );
  }
}

class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Radial gradient like the HTML version
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.8), // roughly “at 50% -10%”
            radius: 1.2,
            colors: [Color(0xFF0B1220), Color(0xFF0F172A)],
            stops: [0.0, 1.0],
          ),
        ),
        child: const SafeArea(
          child: Center(child: FloatingCard()),
        ),
      ),
    );
  }
}

class FloatingCard extends StatefulWidget {
  const FloatingCard({super.key});

  @override
  State<FloatingCard> createState() => _FloatingCardState();
}

class _FloatingCardState extends State<FloatingCard> with SingleTickerProviderStateMixin {
  late final AnimationController _floatCtrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat(reverse: true);

  late final Animation<double> _offsetY = Tween<double>(begin: 0, end: -6).animate(
    CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _floatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.of(context).textScaleFactor.clamp(0.9, 1.2);
    return AnimatedBuilder(
      animation: _floatCtrl,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _offsetY.value),
        child: child,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          decoration: BoxDecoration(
            color: const Color(0x9910172A), // translucent card
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0x26293B5A)), // subtle outline
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 30, offset: Offset(0, 10)),
            ],
          ),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: textScale),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PulseDot(),
                SizedBox(height: 14),
                TitleAndSubtitle(),
                SizedBox(height: 10),
                FooterYear(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PulseDot extends StatefulWidget {
  const PulseDot({super.key});

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  late final Animation<double> _scale = Tween(begin: 1.0, end: 1.35).animate(
    CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
  );
  late final Animation<double> _opacity = Tween(begin: 0.7, end: 1.0).animate(
    CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Opacity(
        opacity: _opacity.value,
        child: Transform.scale(
          scale: _scale.value,
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: Color(0xFF38BDF8), // accent
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

class TitleAndSubtitle extends StatelessWidget {
  const TitleAndSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // clamp font sizes like clamp() in CSS
    final width = MediaQuery.of(context).size.width;
    final h1Size = width < 380 ? 28.0 : (width < 800 ? 36.0 : 44.0);

    return Column(
      children: [
        Text(
          'Coming soon',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: h1Size,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We’re building something awesome. Check back shortly.',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class FooterYear extends StatelessWidget {
  const FooterYear({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '© ${DateTime.now().year} Your Brand',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white60),
    );
  }
}
