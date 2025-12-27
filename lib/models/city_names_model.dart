class CityNamesModel {
  final String? name;
  final String? lat;
  final String? lng;

  CityNamesModel({
    this.name,
    this.lat,
    this.lng,
  });

  factory CityNamesModel.fromJson(Map<String, dynamic> json) {
    return CityNamesModel(
      name: json['name'] as String?,
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'lat': lat,
      'lng': lng,
    };
  }
}
