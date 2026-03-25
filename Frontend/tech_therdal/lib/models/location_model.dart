class LocationModel {
  final String district;
  final double latitude;
  final double longitude;

  LocationModel({
    required this.district,
    required this.latitude,
    required this.longitude,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      district: json['district'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
    );
  }
}
