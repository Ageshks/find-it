// core/di/injection.dart
import 'package:findit/features/rides/data/datasources/ride_remote_data_source.dart';
import 'package:findit/features/rides/domain/repositories/ride_repository_impl.dart';
import 'package:get_it/get_it.dart';

import '../../features/rides/domain/repositories/ride_repository.dart';
import '../../features/rides/domain/usecases/create_ride.dart';
import '../../features/rides/domain/usecases/search_rides.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Data sources
  sl.registerLazySingleton<RideRemoteDataSource>(
    () => InMemoryRideRemoteDataSource(),
  );

  // Repositories
  sl.registerLazySingleton<RideRepository>(() => RideRepositoryImpl(sl()));

  // Use cases
  sl.registerFactory(() => CreateRideUseCase(sl()));
  sl.registerFactory(() => SearchRidesUseCase(sl()));
}
