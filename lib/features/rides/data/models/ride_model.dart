import 'package:findit/features/rides/domain/entities/ride_entities.dart';

class RideModel extends RideEntity {
  const RideModel({
    required super.id,
    required super.driverId,
    required super.origin,
    required super.destination,
    required super.departureTime,
    required super.availableSeats,
    super.pricePerSeat,
  });

  factory RideModel.fromJson(Map<String, dynamic> json) => RideModel(
    id: json['id'] as String,
    driverId: json['driverId'] as String,
    origin: json['origin'] as String,
    destination: json['destination'] as String,
    departureTime: DateTime.parse(json['departureTime'] as String),
    availableSeats: json['availableSeats'] as int,
    pricePerSeat: (json['pricePerSeat'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'driverId': driverId,
    'origin': origin,
    'destination': destination,
    'departureTime': departureTime.toIso8601String(),
    'availableSeats': availableSeats,
    'pricePerSeat': pricePerSeat,
  };
}
