import 'package:findit/features/rides/data/datasources/ride_remote_data_source.dart';
import 'package:findit/features/rides/data/models/ride_model.dart';
import 'package:findit/features/rides/domain/entities/ride_entities.dart';

import '../../domain/repositories/ride_repository.dart';

class RideRepositoryImpl implements RideRepository {
  final RideRemoteDataSource remote;
  RideRepositoryImpl(this.remote);

  @override
  Future<void> createRide(RideEntity ride) => remote.createRide(
    RideModel(
      id: ride.id,
      driverId: ride.driverId,
      origin: ride.origin,
      destination: ride.destination,
      departureTime: ride.departureTime,
      availableSeats: ride.availableSeats,
      pricePerSeat: ride.pricePerSeat,
    ),
  );

  @override
  Future<List<RideEntity>> searchRides({
    required String origin,
    required String destination,
  }) async {
    final res = await remote.searchRides(origin, destination);
    return List<RideEntity>.from(res);
  }
}
