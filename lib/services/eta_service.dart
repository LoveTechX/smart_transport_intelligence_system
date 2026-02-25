class ETAService {
  static double calculateETA({
    required double distanceKm,
    required double speedKmH,
  }) {
    if (speedKmH <= 0) return double.infinity;
    return distanceKm / speedKmH * 60;
  }
}