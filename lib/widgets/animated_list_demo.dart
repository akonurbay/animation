import 'package:flutter/material.dart';

class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({super.key});

  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<String> _items = List.generate(4, (i) => 'Item ${i + 1}');

  void _add() {
    final idx = _items.length;
    _items.add('Item ${idx + 1}');
    _listKey.currentState?.insertItem(idx, duration: const Duration(milliseconds: 400));
  }

  void _remove(int index) {
    final removed = _items.removeAt(index);
    _listKey.currentState?.removeItem(index, (context, anim) => SizeTransition(sizeFactor: anim, child: _tile(removed)), duration: const Duration(milliseconds: 400));
  }

  Widget _tile(String text) => ListTile(title: Text(text), leading: const Icon(Icons.label));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedList')),
      floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, anim) {
          final item = _items[index];
          return SizeTransition(sizeFactor: anim, child: Dismissible(key: ValueKey(item), onDismissed: (_) => _remove(index), child: _tile(item)));
        },
      ),
    );
  }
}
