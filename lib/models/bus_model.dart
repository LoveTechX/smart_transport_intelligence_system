class BusModel {
  final String id;
  final double latitude;
  final double longitude;
  final double speed;
  final String status;
  final DateTime? lastUpdated;

  BusModel({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.status,
    this.lastUpdated,
  });

  factory BusModel.fromFirestore(String id, Map<String, dynamic> data) {
    return BusModel(
      id: id,
      latitude: data['latitude'],
      longitude: data['longitude'],
      speed: data['speed'],
      status: data['status'],
      lastUpdated: data['lastUpdated']?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'speed': speed,
      'status': status,
      'lastUpdated': lastUpdated,
    };
  }
}