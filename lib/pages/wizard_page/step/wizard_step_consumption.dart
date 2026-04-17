import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/model/wizard_data.dart';
import 'package:green_track/pages/wizard_page/data/wizard_provider.dart';
import 'package:green_track/pages/wizard_page/widgets/wizard_section_header.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class WizardStepConsumption extends StatelessWidget {
  const WizardStepConsumption({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context)!;
    final WizardData data = context.watch<WizardProvider>().data;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l.section_consumption,
            style: const TextStyle(fontSize: 26.0, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 20.0),
          WizardSectionHeader(
            icon: AppIcons.shoppingCart,
            label: l.consumption_equipment,
          ),
          const SizedBox(height: 10.0),
          Container(
            padding: const EdgeInsetsDirectional.all(16.0),
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.all(Radius.circular(16.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l.consumption_label, style: _kLabelStyle),
                const SizedBox(height: 10.0),
                Row(
                  spacing: 8.0,
                  children: <Widget>[
                    Expanded(
                      child: _ToggleButton(
                        label: l.consumption_new,
                        isSelected: data.consumptionPreference == ConsumptionPreference.newItems,
                        onTap: () => context.read<WizardProvider>().updateData(
                          data.copyWith(consumptionPreference: ConsumptionPreference.newItems),
                        ),
                      ),
                    ),
                    Expanded(
                      child: _ToggleButton(
                        label: l.consumption_second_hand,
                        isSelected: data.consumptionPreference == ConsumptionPreference.secondHand,
                        onTap: () => context.read<WizardProvider>().updateData(
                          data.copyWith(consumptionPreference: ConsumptionPreference.secondHand),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleButton extends StatelessWidget {
  const _ToggleButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 41.0,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondary : AppColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
          border: isSelected
              ? Border.all(color: AppColors.primaryDark, width: 2.0)
              : null,
          boxShadow: isSelected
              ? null
              : const <BoxShadow>[
                  BoxShadow(color: Color(0x1A000000), blurRadius: 2.0),
                ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primaryDark : AppColors.primary,
            fontSize: 15.0,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

const TextStyle _kLabelStyle = TextStyle(
  color: AppColors.primary,
  fontSize: 15.0,
  fontWeight: FontWeight.w600,
);
