import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/app_localizations.dart';
import '../home/home_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const route = '/';
  const SplashScreen({super.key});
  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _progressStep = 0.04;
  static const _stepDelay = Duration(milliseconds: 30);

  double progress = 0;

  @override
  void initState() {
    super.initState();
    _simulateLoad();
  }

  Future<void> _simulateLoad() async {
    while (progress < 1) {
      await Future.delayed(_stepDelay);
      if (!mounted) return;
      setState(() => progress = (progress + _progressStep).clamp(0, 1));
    }
    if (mounted) {
      Navigator.of(context).pushReplacementNamed(HomeScreen.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/svg/background.svg',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/svg/logo.svg', width: 140, height: 140),
                const SizedBox(height: 24),
                Text(
                  t.appTitle,

                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 240,
                  child: LinearProgressIndicator(value: progress, backgroundColor: Colors.white24, valueColor: AlwaysStoppedAnimation<Color>(Colors.white),),
                ),
                const SizedBox(height: 8),
                Text(
                  '${t.loading} ${(progress * 100).toInt()}%',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, shadows: [Shadow(blurRadius: 2, color: Colors.black, offset: Offset(0,1))]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
