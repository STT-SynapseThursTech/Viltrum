enum CalculatorServiceType { saleOnly, homeInstallation }

class InstallationDetails {
  const InstallationDetails({
    required this.address,
    this.distanceKm,
    this.distanceCost,
    this.materialsCost,
    this.riskCost,
    this.otherCosts,
    this.finalPrice,
  });

  final String address;
  final double? distanceKm;
  final double? distanceCost;
  final double? materialsCost;
  final double? riskCost;
  final double? otherCosts;
  final double? finalPrice;

  InstallationDetails copyWith({
    String? address,
    double? distanceKm,
    double? distanceCost,
    double? materialsCost,
    double? riskCost,
    double? otherCosts,
    double? finalPrice,
  }) {
    return InstallationDetails(
      address: address ?? this.address,
      distanceKm: distanceKm ?? this.distanceKm,
      distanceCost: distanceCost ?? this.distanceCost,
      materialsCost: materialsCost ?? this.materialsCost,
      riskCost: riskCost ?? this.riskCost,
      otherCosts: otherCosts ?? this.otherCosts,
      finalPrice: finalPrice ?? this.finalPrice,
    );
  }
}
