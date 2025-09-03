import 'package:findit/features/rides/domain/entities/ride_entities.dart';
import 'package:findit/features/rides/domain/usecases/usecase.dart';
import '../repositories/ride_repository.dart';

class CreateRideUseCase implements UseCase<void, RideEntity> {
  final RideRepository repository;
  CreateRideUseCase(this.repository);

  @override
  Future<void> call(RideEntity params) {
    return repository.createRide(params);
  }
}
