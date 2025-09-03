import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart' as di;
import 'features/rides/presentation/bloc/ride_bloc.dart';
import 'features/rides/domain/usecases/create_ride.dart';
import 'features/rides/domain/usecases/search_rides.dart';
import 'features/rides/domain/entities/ride_entities.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initDependencies(); // Corrected function call
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RideBloc>(
          create: (_) => RideBloc(
            createRideUseCase: di.sl<CreateRideUseCase>(),
            searchRidesUseCase: di.sl<SearchRidesUseCase>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'FindIt - College Ride Share',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FindIt Ride Sharing")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Example of triggering a search
                context.read<RideBloc>().add(
                  SearchRidesEvent("Campus", "Downtown"),
                );
              },
              child: const Text("Search Rides"),
            ),
            ElevatedButton(
              onPressed: () {
                // Example of creating a ride (replace with real RideEntity)
                final ride = RideEntity(
                  id: "1",
                  driverId: "driver123",
                  origin: "Campus",
                  destination: "Downtown",
                  departureTime: DateTime.now().add(const Duration(hours: 1)),
                  availableSeats: 3,
                );
                context.read<RideBloc>().add(CreateRideEvent(ride));
              },
              child: const Text("Create Ride"),
            ),
          ],
        ),
      ),
    );
  }
}
