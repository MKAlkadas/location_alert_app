class AddressModel {
  int? id;
  String address;
  double lat;
  double lng;
  String createdAt;

  AddressModel({
    this.id,
    required this.address,
    required this.lat,
    required this.lng,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'address': address,
      'lat': lat,
      'lng': lng,
      'created_at': createdAt,
    };
  }

  factory AddressModel.fromMap(Map<String, dynamic> map) {
    return AddressModel(
      id: map['id'],
      address: map['address'],
      lat: map['lat'],
      lng: map['lng'],
      createdAt: map['created_at'],
    );
  }
}
