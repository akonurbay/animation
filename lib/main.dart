import 'package:flutter/material.dart';
import 'widgets/staggered_demo.dart';
import 'widgets/hero_demo.dart';
import 'widgets/animated_list_demo.dart';
import 'widgets/lottie_demo.dart';
import 'widgets/onboarding.dart';
import 'widgets/custom_route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animations Homework 26',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animations Homework 26')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HeroDemo()),
              ),
              child: const Text('Hero: List → Details'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StaggeredDemo()),
              ),
              child: const Text('Staggered Animation (Interval)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimatedListDemo()),
              ),
              child: const Text('AnimatedList demo'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LottieDemo()),
              ),
              child: const Text('Lottie demo (network)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Onboarding()),
              ),
              child: const Text('Onboarding (PageView + indicators)'),
            ),
            const SizedBox(height: 12),
            const Text('AnimatedSwitcher demo:'),
            const SizedBox(height: 8),
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: SizeTransition(sizeFactor: anim, axisAlignment: -1.0, child: child)),
                child: _showFirst
                    ? Container(key: const ValueKey(1), width: 200, height: 80, color: Colors.indigo, alignment: Alignment.center, child: const Text('First', style: TextStyle(color: Colors.white)))
                    : Container(key: const ValueKey(2), width: 200, height: 80, color: Colors.teal, alignment: Alignment.center, child: const Text('Second', style: TextStyle(color: Colors.white))),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => setState(() => _showFirst = !_showFirst),
              child: const Text('Toggle Switcher'),
            ),
          ],
        ),
      ),
    );
  }
}
