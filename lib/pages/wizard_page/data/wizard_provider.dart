import 'package:flutter/foundation.dart';
import 'package:green_track/model/wizard_data.dart';

class WizardProvider extends ChangeNotifier {
  int _currentStep = 0;
  WizardData _data = WizardData();

  static const int totalSteps = 3;

  int get currentStep => _currentStep;
  WizardData get data => _data;

  void nextStep() {
    if (_currentStep < totalSteps - 1) {
      _currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  void updateData(WizardData data) {
    _data = data;
    notifyListeners();
  }
}
