import 'dart:async';
import '../models/ride_model.dart';

abstract class RideRemoteDataSource {
  Future<void> createRide(RideModel ride);
  Future<List<RideModel>> searchRides(String origin, String destination);
}

/// In-memory implementation for quick start and testing.
/// Replace with HTTP/Dio-backed implementation later.
class InMemoryRideRemoteDataSource implements RideRemoteDataSource {
  final _items = <RideModel>[];

  InMemoryRideRemoteDataSource() {
    // seed demo data
    _items.addAll([
      RideModel(
        id: 'r1',
        driverId: 'u123',
        origin: 'Campus North Gate',
        destination: 'City Center',
        departureTime: DateTime.now().add(const Duration(hours: 2)),
        availableSeats: 3,
        pricePerSeat: 50,
      ),
      RideModel(
        id: 'r2',
        driverId: 'u456',
        origin: 'Hostel 3',
        destination: 'Railway Station',
        departureTime: DateTime.now().add(const Duration(hours: 1)),
        availableSeats: 2,
        pricePerSeat: 40,
      ),
    ]);
  }

  @override
  Future<void> createRide(RideModel ride) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _items.add(ride);
  }

  @override
  Future<List<RideModel>> searchRides(String origin, String destination) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final o = origin.toLowerCase();
    final d = destination.toLowerCase();
    return _items
        .where(
          (r) =>
              r.origin.toLowerCase().contains(o) &&
              r.destination.toLowerCase().contains(d),
        )
        .toList();
  }
}
