import 'package:equatable/equatable.dart';
import 'package:findit/features/rides/domain/entities/ride_entities.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_ride.dart';
import '../../domain/usecases/search_rides.dart'; // <- makes SearchRidesParams available

// EVENTS
abstract class RideEvent extends Equatable {
  const RideEvent();
  @override
  List<Object?> get props => [];
}

class CreateRideEvent extends RideEvent {
  final RideEntity ride;
  const CreateRideEvent(this.ride);
  @override
  List<Object?> get props => [ride];
}

class SearchRidesEvent extends RideEvent {
  final String origin;
  final String destination;
  const SearchRidesEvent(this.origin, this.destination);
  @override
  List<Object?> get props => [origin, destination];
}

// STATES
abstract class RideState extends Equatable {
  const RideState();
  @override
  List<Object?> get props => [];
}

class RideInitial extends RideState {}

class RideLoading extends RideState {}

class RideCreated extends RideState {}

class RidesLoaded extends RideState {
  final List<RideEntity> rides;
  const RidesLoaded(this.rides);
  @override
  List<Object?> get props => [rides];
}

class RideError extends RideState {
  final String message;
  const RideError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLOC
class RideBloc extends Bloc<RideEvent, RideState> {
  final CreateRideUseCase createRideUseCase;
  final SearchRidesUseCase searchRidesUseCase;

  RideBloc({required this.createRideUseCase, required this.searchRidesUseCase})
    : super(RideInitial()) {
    on<CreateRideEvent>(_onCreateRide);
    on<SearchRidesEvent>(_onSearchRides);
  }

  Future<void> _onCreateRide(
    CreateRideEvent event,
    Emitter<RideState> emit,
  ) async {
    emit(RideLoading());
    try {
      await createRideUseCase(event.ride);
      emit(RideCreated());
    } catch (e) {
      emit(RideError(e.toString()));
    }
  }

  Future<void> _onSearchRides(
    SearchRidesEvent event,
    Emitter<RideState> emit,
  ) async {
    emit(RideLoading());
    try {
      // <-- CREATE and PASS the param object defined in the usecase file
      final rides = await searchRidesUseCase(
        SearchRidesParams(origin: event.origin, destination: event.destination),
      );
      emit(RidesLoaded(rides));
    } catch (e) {
      emit(RideError(e.toString()));
    }
  }
}
