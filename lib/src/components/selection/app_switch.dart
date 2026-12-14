import 'package:flutter/material.dart';

import '../../theme/citexa_colors.dart';

/// Branded on/off switch, compact in the Bootstrap manner: a small pill that sits well next to body text.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged, this.activeColor});

  final bool value;
  final ValueChanged<bool>? onChanged;

  /// Track color when on; the accent of the theme otherwise.
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // Material's switch has one size; it is drawn and then fitted into a smaller box.
    return SizedBox(
      width: 36,
      height: 28,
      child: FittedBox(
        child: Switch(
          value: value,
          onChanged: onChanged,
          padding: EdgeInsets.zero,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          // An invisible icon keeps the knob the same size on and off.
          thumbIcon: const WidgetStatePropertyAll(Icon(Icons.circle, color: Colors.transparent)),
          activeThumbColor: colors.onPrimary,
          activeTrackColor: activeColor ?? colors.primary,
          inactiveThumbColor: colors.textSecondary,
          inactiveTrackColor: colors.outline,
          trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
        ),
      ),
    );
  }
}
