import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pc = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  Widget _indicator(bool active) {
    return AnimatedContainer(duration: const Duration(milliseconds: 300), margin: const EdgeInsets.symmetric(horizontal: 6), width: active ? 18 : 8, height: 8, decoration: BoxDecoration(color: active ? Colors.indigo : Colors.grey, borderRadius: BorderRadius.circular(4)));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _pageContent('Welcome', 'Easy onboarding screen 1'),
      _pageContent('Discover', 'Animated indicators and content'),
      _pageContent('Get Started', 'Finish and navigate to app'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Column(children: [
        Expanded(
          child: PageView(controller: _pc, onPageChanged: (i) => setState(() => _page = i), children: pages),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(pages.length, (i) => _indicator(i == _page))),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(children: [
            TextButton(onPressed: () => _pc.jumpToPage(pages.length - 1), child: const Text('Skip')),
            const Spacer(),
            ElevatedButton(onPressed: () => _page < pages.length - 1 ? _pc.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease) : Navigator.of(context).pop(), child: Text(_page < pages.length - 1 ? 'Next' : 'Done'))
          ]),
        )
      ]),
    );
  }

  Widget _pageContent(String title, String subtitle) => Center(child: Padding(padding: const EdgeInsets.all(24.0), child: Column(mainAxisSize: MainAxisSize.min, children: [Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)), const SizedBox(height: 12), Text(subtitle, textAlign: TextAlign.center)])));
}
