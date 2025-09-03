import 'package:equatable/equatable.dart';

class RideEntity extends Equatable {
  final String id;
  final String driverId;
  final String origin;
  final String destination;
  final DateTime departureTime;
  final int availableSeats;
  final double? pricePerSeat; // optional

  const RideEntity({
    required this.id,
    required this.driverId,
    required this.origin,
    required this.destination,
    required this.departureTime,
    required this.availableSeats,
    this.pricePerSeat,
  });

  @override
  List<Object?> get props => [
    id,
    driverId,
    origin,
    destination,
    departureTime,
    availableSeats,
    pricePerSeat,
  ];
}
