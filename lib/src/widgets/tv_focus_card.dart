import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TvFocusCard extends StatefulWidget {
  const TvFocusCard({super.key, required this.child, required this.onPressed, this.autofocus = false});
  final Widget child;
  final VoidCallback onPressed;
  final bool autofocus;
  @override
  State<TvFocusCard> createState() => _TvFocusCardState();
}
class _TvFocusCardState extends State<TvFocusCard> {
  bool focused = false;
  @override
  Widget build(BuildContext context) => FocusableActionDetector(
    autofocus: widget.autofocus,
    onFocusChange: (value) {
      setState(() => focused = value);
      if (value) Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 180), alignment: 0.5);
    },
    shortcuts: const {
      SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
    },
    actions: {ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) { widget.onPressed(); return null; })},
    child: GestureDetector(
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: focused ? Colors.redAccent : Colors.transparent, width: 3)),
        child: widget.child,
      ),
    ),
  );
}
