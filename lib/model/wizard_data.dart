enum BikeType { mechanical, electric }

enum HousingType { apartment, house }

enum HeatingSource { wood, gas, electricity }

enum ConsumptionPreference { newItems, secondHand }

class WizardData {
  WizardData({
    this.carKm = 12000,
    this.carPassengers = 1,
    this.bikeType,
    this.bikeKm = 1000,
    this.housingType,
    this.housingSurface,
    this.heatingSource,
    this.consumptionPreference,
  });

  final int carKm;
  final int carPassengers;
  final BikeType? bikeType;
  final int bikeKm;
  final HousingType? housingType;
  final int? housingSurface;
  final HeatingSource? heatingSource;
  final ConsumptionPreference? consumptionPreference;

  WizardData copyWith({
    int? carKm,
    int? carPassengers,
    BikeType? bikeType,
    int? bikeKm,
    HousingType? housingType,
    int? housingSurface,
    HeatingSource? heatingSource,
    ConsumptionPreference? consumptionPreference,
  }) => WizardData(
    carKm: carKm ?? this.carKm,
    carPassengers: carPassengers ?? this.carPassengers,
    bikeType: bikeType ?? this.bikeType,
    bikeKm: bikeKm ?? this.bikeKm,
    housingType: housingType ?? this.housingType,
    housingSurface: housingSurface ?? this.housingSurface,
    heatingSource: heatingSource ?? this.heatingSource,
    consumptionPreference: consumptionPreference ?? this.consumptionPreference,
  );
}
