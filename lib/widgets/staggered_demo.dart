import 'package:flutter/material.dart';

class StaggeredDemo extends StatefulWidget {
  const StaggeredDemo({super.key});

  @override
  State<StaggeredDemo> createState() => _StaggeredDemoState();
}

class _StaggeredDemoState extends State<StaggeredDemo> with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  late final Animation<double> _fade1, _slide1, _fade2, _slide2;

  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _fade1 = CurvedAnimation(parent: _ctl, curve: const Interval(0.0, 0.4, curve: Curves.easeIn));
    _slide1 = CurvedAnimation(parent: _ctl, curve: const Interval(0.0, 0.4, curve: Curves.easeOut));

    _fade2 = CurvedAnimation(parent: _ctl, curve: const Interval(0.4, 0.8, curve: Curves.easeIn));
    _slide2 = CurvedAnimation(parent: _ctl, curve: const Interval(0.4, 0.8, curve: Curves.easeOut));

    _ctl.forward();
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered (Interval)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _ctl,
              builder: (context, child) {
                return Opacity(opacity: _fade1.value, child: Transform.translate(offset: Offset(0, 30 * (1 - _slide1.value)), child: child));
              },
              child: Card(margin: const EdgeInsets.all(8), child: const SizedBox(width: 300, height: 60, child: Center(child: Text('Title', style: TextStyle(fontSize: 18)))))),
            AnimatedBuilder(
              animation: _ctl,
              builder: (context, child) {
                return Opacity(opacity: _fade2.value, child: Transform.translate(offset: Offset(0, 30 * (1 - _slide2.value)), child: child));
              },
              child: Card(margin: const EdgeInsets.all(8), child: const SizedBox(width: 300, height: 60, child: Center(child: Text('Subtitle / details')))),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () { _ctl.forward(from: 0); }, child: const Text('Replay'))
          ],
        ),
      ),
    );
  }
}
