import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/model/wizard_data.dart';
import 'package:green_track/pages/wizard_page/data/wizard_provider.dart';
import 'package:green_track/pages/wizard_page/widgets/wizard_section_header.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:provider/provider.dart';

class WizardStepHousing extends StatefulWidget {
  const WizardStepHousing({super.key});

  @override
  State<WizardStepHousing> createState() => _WizardStepHousingState();
}

class _WizardStepHousingState extends State<WizardStepHousing> {
  late final TextEditingController _surfaceController;

  @override
  void initState() {
    super.initState();
    final int? surface = context.read<WizardProvider>().data.housingSurface;
    _surfaceController = TextEditingController(
      text: surface != null ? '$surface' : '',
    );
  }

  @override
  void dispose() {
    _surfaceController.dispose();
    super.dispose();
  }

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
            l.section_housing,
            style: const TextStyle(fontSize: 26.0, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 20.0),
          WizardSectionHeader(icon: AppIcons.house, label: l.housing_characteristics),
          const SizedBox(height: 10.0),
          _CharacteristicsCard(
            data: data,
            surfaceController: _surfaceController,
            onTypeChanged: (HousingType type) {
              context.read<WizardProvider>().updateData(data.copyWith(housingType: type));
            },
            onSurfaceChanged: (int? surface) {
              context.read<WizardProvider>().updateData(data.copyWith(housingSurface: surface));
            },
          ),
          const SizedBox(height: 24.0),
          WizardSectionHeader(icon: AppIcons.heating, label: l.housing_heating_source),
          const SizedBox(height: 10.0),
          Column(
            spacing: 8.0,
            children: <Widget>[
              _HeatingOption(
                label: l.housing_heating_source_wood,
                value: HeatingSource.wood,
                groupValue: data.heatingSource,
                onTap: () => context.read<WizardProvider>().updateData(
                  data.copyWith(heatingSource: HeatingSource.wood),
                ),
              ),
              _HeatingOption(
                label: l.housing_heating_source_gas,
                value: HeatingSource.gas,
                groupValue: data.heatingSource,
                onTap: () => context.read<WizardProvider>().updateData(
                  data.copyWith(heatingSource: HeatingSource.gas),
                ),
              ),
              _HeatingOption(
                label: l.housing_heating_source_electricity,
                value: HeatingSource.electricity,
                groupValue: data.heatingSource,
                onTap: () => context.read<WizardProvider>().updateData(
                  data.copyWith(heatingSource: HeatingSource.electricity),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CharacteristicsCard extends StatelessWidget {
  const _CharacteristicsCard({
    required this.data,
    required this.surfaceController,
    required this.onTypeChanged,
    required this.onSurfaceChanged,
  });

  final WizardData data;
  final TextEditingController surfaceController;
  final ValueChanged<HousingType> onTypeChanged;
  final ValueChanged<int?> onSurfaceChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsetsDirectional.all(16.0),
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.all(Radius.circular(16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(l.housing_characteristics_type_label, style: _kLabelStyle),
          const SizedBox(height: 10.0),
          Row(
            spacing: 8.0,
            children: <Widget>[
              Expanded(
                child: _ToggleButton(
                  label: l.housing_characteristics_type_apartment,
                  isSelected: data.housingType == HousingType.apartment,
                  onTap: () => onTypeChanged(HousingType.apartment),
                ),
              ),
              Expanded(
                child: _ToggleButton(
                  label: l.housing_characteristics_type_house,
                  isSelected: data.housingType == HousingType.house,
                  onTap: () => onTypeChanged(HousingType.house),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Text(l.housing_characteristics_surface_label, style: _kLabelStyle),
          const SizedBox(height: 8.0),
          Container(
            height: 36.0,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 10.0),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            child: Row(
              children: <Widget>[
                Icon(AppIcons.squareFoot, color: AppColors.tertiary, size: 18.0),
                const SizedBox(width: 6.0),
                Expanded(
                  child: TextField(
                    controller: surfaceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: l.housing_characteristics_surface_hint,
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsetsDirectional.zero,
                    ),
                    onChanged: (String value) {
                      final int? surface = int.tryParse(value);
                      onSurfaceChanged(surface != null && surface > 0 ? surface : null);
                    },
                  ),
                ),
                const Text(
                  'm2',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 15.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatingOption extends StatelessWidget {
  const _HeatingOption({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onTap,
  });

  final String label;
  final HeatingSource value;
  final HeatingSource? groupValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 41.0,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondary : AppColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
          border: isSelected
              ? Border.all(color: AppColors.primaryDark, width: 2.0)
              : null,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppColors.primaryDark : AppColors.primary,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (isSelected)
              Container(
                width: 25.0,
                height: 25.0,
                decoration: const BoxDecoration(
                  color: AppColors.primaryDark,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: AppColors.white, size: 14.0),
              )
            else
              Container(
                width: 26.0,
                height: 26.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.disabled, width: 2.0),
                ),
              ),
          ],
        ),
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
