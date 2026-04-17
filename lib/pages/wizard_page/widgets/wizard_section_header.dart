import 'package:flutter/material.dart';
import 'package:green_track/res/app_colors.dart';

class WizardSectionHeader extends StatelessWidget {
  const WizardSectionHeader({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.0,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: const BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          child: Icon(icon, size: 22.0, color: AppColors.primary),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
