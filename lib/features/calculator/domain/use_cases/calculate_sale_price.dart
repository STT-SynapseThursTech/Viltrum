class SalePriceResult {
  const SalePriceResult({
    required this.squareFeetPerUnit,
    required this.totalSquareFeet,
    required this.price,
  });

  final double squareFeetPerUnit;
  final double totalSquareFeet;
  final double price;
}

class CalculateSalePrice {
  const CalculateSalePrice();

  SalePriceResult? call({
    required double widthCm,
    required double heightCm,
    required int quantity,
    required double? pricePerSquareFoot,
  }) {
    if (widthCm <= 0 || heightCm <= 0 || quantity <= 0) {
      return null;
    }

    if (pricePerSquareFoot == null || pricePerSquareFoot <= 0) {
      return null;
    }

    final squareFeetPerUnit = calculateSquareFeet(widthCm, heightCm);
    final totalSquareFeet = squareFeetPerUnit * quantity;
    final rawPrice = totalSquareFeet * pricePerSquareFoot;

    return SalePriceResult(
      squareFeetPerUnit: squareFeetPerUnit,
      totalSquareFeet: totalSquareFeet,
      price: roundSalePrice(rawPrice),
    );
  }

  double calculateSquareFeet(double widthCm, double heightCm) {
    if (widthCm <= 0 || heightCm <= 0) {
      return 0;
    }

    return (widthCm * heightCm) / 900;
  }

  double roundSalePrice(double price) {
    if (price <= 0) {
      return 0;
    }

    return price.roundToDouble();
  }
}
