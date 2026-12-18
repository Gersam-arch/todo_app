import 'package:flutter/material.dart';
import '../../../app/theme.dart';

class FabAction {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  const FabAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });
}

class ExpandableFab extends StatefulWidget {
  final List<FabAction> actions;
  const ExpandableFab({super.key, required this.actions});

  @override
  State<ExpandableFab> createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );
  bool _open = false;

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _controller.forward() : _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAction(FabAction action) {
    final color = action.destructive ? Colors.redAccent : AppTheme.ink;

    return SizeTransition(
      sizeFactor: _curve,
      axisAlignment: 1, // grows upward from the main button
      child: FadeTransition(
        opacity: _curve,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              _toggle();
              action.onTap();
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    action.label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(action.icon, color: color, size: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Light scrim: tap anywhere outside to close
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !_open,
            child: GestureDetector(
              onTap: _toggle,
              child: FadeTransition(
                opacity: _curve,
                child: Container(color: const Color(0xD9F7F7F5)),
              ),
            ),
          ),
        ),
        Positioned(
          right: 20,
          bottom: 20,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final action in widget.actions) _buildAction(action),
              FloatingActionButton(
                onPressed: _toggle,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Icon(
                    _open ? Icons.close : Icons.edit,
                    key: ValueKey(_open),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}