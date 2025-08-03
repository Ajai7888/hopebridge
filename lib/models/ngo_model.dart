class NgoModel {
  final String id;
  final String name;
  final String contactPerson;
  final String phone;
  final double latitude;
  final double longitude;

  NgoModel({
    required this.id,
    required this.name,
    required this.contactPerson,
    required this.phone,
    required this.latitude,
    required this.longitude,
  });

  factory NgoModel.fromMap(Map<String, dynamic> map, String id) {
    return NgoModel(
      id: id,
      name: map['name'] ?? '',
      contactPerson: map['contactPerson'] ?? '',
      phone: map['phone'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'contactPerson': contactPerson,
      'phone': phone,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
