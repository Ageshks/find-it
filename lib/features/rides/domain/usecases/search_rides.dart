import 'package:findit/features/rides/domain/entities/ride_entities.dart';
import 'package:findit/features/rides/domain/usecases/usecase.dart';
import '../repositories/ride_repository.dart';

/// Param object for searching rides
class SearchRidesParams {
  final String origin;
  final String destination;
  const SearchRidesParams({required this.origin, required this.destination});
}

/// UseCase: returns a List<RideEntity> given SearchRidesParams
class SearchRidesUseCase
    implements UseCase<List<RideEntity>, SearchRidesParams> {
  final RideRepository repository;
  SearchRidesUseCase(this.repository);

  @override
  Future<List<RideEntity>> call(SearchRidesParams params) {
    return repository.searchRides(
      origin: params.origin,
      destination: params.destination,
    );
  }
}
