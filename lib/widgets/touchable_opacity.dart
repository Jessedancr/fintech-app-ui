import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class TouchableOpacity extends StatefulWidget {
  final Widget child;
  final double activeOpacity;
  final void Function()? onTap;
  const TouchableOpacity({
    super.key,
    required this.child,
    required this.onTap,
    this.activeOpacity = 0.2,
  });

  @override
  State<TouchableOpacity> createState() => _TouchableOpacityState();
}

class _TouchableOpacityState extends State<TouchableOpacity> {
  final Rx<bool> _isPressed = Rx(false);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _isPressed.value = true,
      onTapUp: (_) => _isPressed.value = false,
      onTapCancel: () => _isPressed.value = false,

      child: Obx(
        () => Opacity(
          opacity: _isPressed.value ? widget.activeOpacity : 1,
          child: widget.child,
        ),
      ),
    );
  }
}
