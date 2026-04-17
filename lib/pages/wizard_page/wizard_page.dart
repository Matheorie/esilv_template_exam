import 'package:flutter/material.dart';
import 'package:green_track/l10n/app_localizations.dart';
import 'package:green_track/pages/results_page/results_page.dart';
import 'package:green_track/pages/shared/app_bar.dart';
import 'package:green_track/pages/wizard_page/data/wizard_provider.dart';
import 'package:green_track/pages/wizard_page/step/wizard_step_consumption.dart';
import 'package:green_track/pages/wizard_page/step/wizard_step_housing.dart';
import 'package:green_track/pages/wizard_page/step/wizard_step_transports.dart';
import 'package:green_track/res/app_colors.dart';
import 'package:provider/provider.dart';

class WizardPage extends StatelessWidget {
  const WizardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<WizardProvider>(
      create: (_) => WizardProvider(),
      child: const _WizardPageBody(),
    );
  }
}

class _WizardPageBody extends StatelessWidget {
  const _WizardPageBody();

  @override
  Widget build(BuildContext context) {
    final int step = context.select<WizardProvider, int>((WizardProvider p) => p.currentStep);
    return Scaffold(
      appBar: GreenTrackAppBar(
        bottom: _WizardProgressBar(
          currentStep: step + 1,
          totalSteps: WizardProvider.totalSteps,
        ),
      ),
      body: switch (step) {
        0 => const WizardStepTransports(),
        1 => const WizardStepHousing(),
        2 => const WizardStepConsumption(),
        _ => const SizedBox.shrink(),
      },
      bottomNavigationBar: _WizardBottomBar(step: step),
    );
  }
}

class _WizardProgressBar extends StatelessWidget implements PreferredSizeWidget {
  const _WizardProgressBar({
    required this.currentStep,
    required this.totalSteps,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            'ÉTAPE $currentStep SUR $totalSteps',
            style: const TextStyle(fontSize: 11.0, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6.0),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(200.0)),
            child: LinearProgressIndicator(
              value: currentStep / totalSteps,
              backgroundColor: AppColors.white,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 12.0,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(44.0);
}

class _WizardBottomBar extends StatelessWidget {
  const _WizardBottomBar({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context)!;
    final bool isLastStep = step == WizardProvider.totalSteps - 1;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.disabled, width: 0.5)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
          child: Row(
            spacing: 12.0,
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: step == 0
                      ? () {}
                      : () => context.read<WizardProvider>().previousStep(),
                  child: Text(
                    step == 0 ? l.buttons_bar_cancel : l.buttons_bar_previous,
                  ),
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    if (isLastStep) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ResultsPage(),
                        ),
                      );
                    } else {
                      context.read<WizardProvider>().nextStep();
                    }
                  },
                  child: Text(
                    isLastStep ? l.buttons_bar_compute : l.buttons_bar_continue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
