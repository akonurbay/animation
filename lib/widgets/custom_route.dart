import 'package:flutter/material.dart';

class PageRouteBuilderCustom extends PageRouteBuilder {
  final WidgetBuilder builder;
  PageRouteBuilderCustom({required this.builder})
      : super(
          pageBuilder: (context, a1, a2) => builder(context),
          transitionDuration: const Duration(milliseconds: 450),
          transitionsBuilder: (context, anim, secAnim, child) {
            final fade = CurvedAnimation(parent: anim, curve: Curves.easeIn);
            final slide = Tween<Offset>(begin: const Offset(0.0, 0.08), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut));
            return FadeTransition(opacity: fade, child: SlideTransition(position: slide, child: child));
          },
        );
}
