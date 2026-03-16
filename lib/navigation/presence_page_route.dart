import 'package:flutter/material.dart';

class PresencePageRoute<T> extends PageRouteBuilder<T> {
  PresencePageRoute({
    required this.child,
    super.settings,
    this.alignment = const Alignment(0, 0.08),
  }) : super(
         transitionDuration: const Duration(milliseconds: 700),
         reverseTransitionDuration: const Duration(milliseconds: 520),
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionsBuilder:
             (context, animation, secondaryAnimation, routedChild) {
               final entrance = CurvedAnimation(
                 parent: animation,
                 curve: Curves.easeOutCubic,
                 reverseCurve: Curves.easeInCubic,
               );
               final emphasis = CurvedAnimation(
                 parent: animation,
                 curve: const Interval(0.18, 1, curve: Curves.easeOutExpo),
                 reverseCurve: Curves.easeInCubic,
               );
               final outgoing = CurvedAnimation(
                 parent: secondaryAnimation,
                 curve: Curves.easeOutCubic,
                 reverseCurve: Curves.easeInCubic,
               );

               return AnimatedBuilder(
                 animation: Listenable.merge([
                   animation,
                   secondaryAnimation,
                 ]),
                 child: routedChild,
                 builder: (context, transitionChild) {
                   return DecoratedBox(
                     decoration: BoxDecoration(
                       color: Colors.black.withValues(
                         alpha: outgoing.value * 0.05,
                       ),
                     ),
                     child: FadeTransition(
                       opacity: Tween<double>(
                         begin: 0,
                         end: 1,
                       ).animate(entrance),
                       child: SlideTransition(
                         position:
                             Tween<Offset>(
                               begin: const Offset(0, 0.065),
                               end: Offset.zero,
                             ).animate(emphasis),
                         child: ScaleTransition(
                           scale: Tween<double>(
                             begin: 0.985,
                             end: 1,
                           ).animate(emphasis),
                           alignment: alignment,
                           child: Transform.scale(
                             scale: 1 - (outgoing.value * 0.028),
                             alignment: alignment,
                             child: Transform.translate(
                               offset: Offset(0, -18 * outgoing.value),
                               child: transitionChild,
                             ),
                           ),
                         ),
                       ),
                     ),
                   );
                 },
               );
             },
       );

  final Widget child;
  final Alignment alignment;
}

