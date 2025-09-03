import 'package:findit/features/rides/domain/entities/ride_entities.dart';

abstract class RideRepository {
  Future<void> createRide(RideEntity ride);
  Future<List<RideEntity>> searchRides({
    required String origin,
    required String destination,
  });
}
