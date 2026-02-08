import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieDemo extends StatefulWidget {
  const LottieDemo({super.key});

  @override
  State<LottieDemo> createState() => _LottieDemoState();
}

class _LottieDemoState extends State<LottieDemo> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    // simulate loading
    Future.delayed(const Duration(seconds: 2), () => setState(() => _loading = false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie demo (network)')),
      body: Center(
        child: _loading
            ? Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(height: 150, child: Lottie.network('https://assets2.lottiefiles.com/packages/lf20_usmfx6bp.json')),
                const SizedBox(height: 12),
                const Text('Loading...')
              ])
            : Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(height: 150, child: Lottie.network('https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json')),
                const SizedBox(height: 12),
                const Text('Success!')
              ]),
      ),
    );
  }
}
