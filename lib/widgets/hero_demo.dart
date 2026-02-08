import 'package:flutter/material.dart';
import 'custom_route.dart';

class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  static final List<String> urls = List.generate(
      6, (i) => 'https://picsum.photos/seed/hero$i/200/200');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero: List → Details')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: urls.length,
        itemBuilder: (context, idx) {
          final url = urls[idx];
          return GestureDetector(
            onTap: () => Navigator.of(context).push(PageRouteBuilderCustom(builder: (_) => DetailPage(imageUrl: url))),
            child: Hero(
              tag: url,
              child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(url, fit: BoxFit.cover)),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatefulWidget {
  final String imageUrl;
  const DetailPage({super.key, required this.imageUrl});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _ctl, curve: Curves.easeIn);
    // start after frame to ensure hero completes
    WidgetsBinding.instance.addPostFrameCallback((_) => _ctl.forward());
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Hero(tag: widget.imageUrl, child: Image.network(widget.imageUrl, height: 300, fit: BoxFit.cover)),
            ),
            FadeTransition(
              opacity: _fade,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                  Text('Title', style: TextStyle(color: Colors.white, fontSize: 24)),
                  SizedBox(height: 8),
                  Text('Details smoothly faded in after the Hero animation completes.', style: TextStyle(color: Colors.white70)),
                ]),
              ),
            )
          ],
        ),
      ),
    );
  }
}
