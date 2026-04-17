import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/model/wizard_data.dart';
import 'package:green_track/pages/wizard_page/data/wizard_provider.dart';
import 'package:green_track/pages/wizard_page/widgets/wizard_section_header.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:green_track/res/app_icons.dart';
import 'package:intl/intl.dart' as intl;
import 'package:provider/provider.dart';

class WizardStepTransports extends StatelessWidget {
  const WizardStepTransports({super.key});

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
            l.section_transports,
            style: const TextStyle(fontSize: 26.0, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 20.0),
          WizardSectionHeader(icon: AppIcons.car, label: l.transports_car),
          const SizedBox(height: 10.0),
          _CarCard(
            km: data.carKm,
            passengers: data.carPassengers,
            onKmChanged: (int km) {
              context.read<WizardProvider>().updateData(data.copyWith(carKm: km));
            },
            onPassengersChanged: (int passengers) {
              context.read<WizardProvider>().updateData(
                data.copyWith(carPassengers: passengers),
              );
            },
          ),
          const SizedBox(height: 24.0),
          WizardSectionHeader(icon: AppIcons.bike, label: l.transports_bike),
          const SizedBox(height: 10.0),
          _BikeCard(
            bikeType: data.bikeType,
            km: data.bikeKm,
            onTypeChanged: (BikeType type) {
              context.read<WizardProvider>().updateData(data.copyWith(bikeType: type));
            },
            onKmChanged: (int km) {
              context.read<WizardProvider>().updateData(data.copyWith(bikeKm: km));
            },
          ),
        ],
      ),
    );
  }
}

class _CarCard extends StatelessWidget {
  const _CarCard({
    required this.km,
    required this.passengers,
    required this.onKmChanged,
    required this.onPassengersChanged,
  });

  final int km;
  final int passengers;
  final ValueChanged<int> onKmChanged;
  final ValueChanged<int> onPassengersChanged;

  static const int _kMaxKm = 15000;

  String _formatKmLabel(int value) {
    final String formatted = intl.NumberFormat.decimalPattern('fr').format(value);
    return value >= _kMaxKm ? '$formatted+ km' : '$formatted km';
  }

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(l.transports_car_km_label, style: _kLabelStyle),
              Text(_formatKmLabel(km), style: _kLabelStyle),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              trackShape: const _GreenSliderTrackShape(),
              thumbShape: const _GreenSliderThumbShape(),
              overlayShape: SliderComponentShape.noOverlay,
              trackHeight: 16.0,
            ),
            child: Slider(
              value: km.toDouble(),
              min: 0.0,
              max: _kMaxKm.toDouble(),
              divisions: 150,
              onChanged: (double value) => onKmChanged(value.toInt()),
            ),
          ),
          const SizedBox(height: 8.0),
          Text('${l.transports_car_passengers} :', style: _kLabelStyle),
          const SizedBox(height: 10.0),
          _PassengerSelector(selected: passengers, onSelect: onPassengersChanged),
        ],
      ),
    );
  }
}

class _BikeCard extends StatelessWidget {
  const _BikeCard({
    required this.bikeType,
    required this.km,
    required this.onTypeChanged,
    required this.onKmChanged,
  });

  final BikeType? bikeType;
  final int km;
  final ValueChanged<BikeType> onTypeChanged;
  final ValueChanged<int> onKmChanged;

  static const int _kMaxKm = 10000;

  String _formatKmLabel(int value) {
    final String formatted = intl.NumberFormat.decimalPattern('fr').format(value);
    return value >= _kMaxKm ? '$formatted+ km' : '$formatted km';
  }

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
          Row(
            spacing: 8.0,
            children: <Widget>[
              Expanded(
                child: _BikeToggleButton(
                  label: l.transports_bike_type_mechanical,
                  isSelected: bikeType == BikeType.mechanical,
                  onTap: () => onTypeChanged(BikeType.mechanical),
                ),
              ),
              Expanded(
                child: _BikeToggleButton(
                  label: l.transports_bike_type_electric,
                  isSelected: bikeType == BikeType.electric,
                  onTap: () => onTypeChanged(BikeType.electric),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(l.transports_car_km_label, style: _kLabelStyle),
              Text(_formatKmLabel(km), style: _kLabelStyle),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              trackShape: const _GreenSliderTrackShape(),
              thumbShape: const _GreenSliderThumbShape(),
              overlayShape: SliderComponentShape.noOverlay,
              trackHeight: 16.0,
            ),
            child: Slider(
              value: km.toDouble(),
              min: 0.0,
              max: _kMaxKm.toDouble(),
              divisions: 100,
              onChanged: (double value) => onKmChanged(value.toInt()),
            ),
          ),
        ],
      ),
    );
  }
}

class _PassengerSelector extends StatelessWidget {
  const _PassengerSelector({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List<Widget>.generate(5, (int index) {
        final int value = index + 1;
        return _PassengerButton(
          value: value,
          isSelected: selected == value,
          onTap: () => onSelect(value),
        );
      }),
    );
  }
}

class _PassengerButton extends StatelessWidget {
  const _PassengerButton({
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  final int value;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String label = value >= 5 ? '5+' : '$value';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 43.0,
        height: 43.0,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondary : AppColors.white,
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          border: isSelected
              ? Border.all(color: AppColors.primaryDark, width: 2.0)
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 18.0,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _BikeToggleButton extends StatelessWidget {
  const _BikeToggleButton({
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
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 2.0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.black,
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ),
        ),
      ),
    );
  }
}

// Forme de la piste du slider (active = secondary, inactive = blanc)
class _GreenSliderTrackShape extends SliderTrackShape {
  const _GreenSliderTrackShape();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    const double trackHeight = 16.0;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    return Rect.fromLTWH(offset.dx, trackTop, parentBox.size.width, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
    );
    // Piste active (gauche)
    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        trackRect.left, trackRect.top, thumbCenter.dx, trackRect.bottom,
        topLeft: const Radius.circular(8.0),
        bottomLeft: const Radius.circular(8.0),
        topRight: const Radius.circular(2.0),
        bottomRight: const Radius.circular(2.0),
      ),
      Paint()..color = AppColors.secondary,
    );
    // Piste inactive (droite)
    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        thumbCenter.dx, trackRect.top, trackRect.right, trackRect.bottom,
        topLeft: const Radius.circular(2.0),
        bottomLeft: const Radius.circular(2.0),
        topRight: const Radius.circular(8.0),
        bottomRight: const Radius.circular(8.0),
      ),
      Paint()..color = AppColors.white,
    );
  }
}

// Forme du curseur : barre verticale 4×44px
class _GreenSliderThumbShape extends SliderComponentShape {
  const _GreenSliderThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(4.0, 44.0);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: 4.0, height: 44.0),
        const Radius.circular(2.0),
      ),
      Paint()..color = AppColors.primaryDark,
    );
  }
}

const TextStyle _kLabelStyle = TextStyle(
  color: AppColors.primary,
  fontSize: 15.0,
  fontWeight: FontWeight.w600,
);
