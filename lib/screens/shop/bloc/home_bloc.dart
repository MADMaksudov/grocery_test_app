import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/data/home_repository.dart';
import '../../shared/models/home_data.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({required HomeRepository homeRepository})
      : _homeRepository = homeRepository,
        super(const HomeState()) {
    on<HomeDataRequested>(_onHomeDataRequested);
  }

  final HomeRepository _homeRepository;

  Future<void> _onHomeDataRequested(
    HomeDataRequested event,
    Emitter<HomeState> emit,
  ) async {
    // Only emit loading if we don't have data yet
    if (state.homeData == null) {
      emit(HomeState(status: HomeStatus.loading, homeData: state.homeData, errorMessage: state.errorMessage));
    }
    
    try {
      final homeData = await _homeRepository.getHomeData();
      // Check if bloc is still active before emitting
      if (!isClosed) {
        emit(HomeState(
          status: HomeStatus.success,
          homeData: homeData,
          errorMessage: state.errorMessage,
        ));
      }
    } catch (error) {
      print('Error in HomeBloc: $error');
      // Check if bloc is still active before emitting
      if (!isClosed) {
        emit(HomeState(
          status: HomeStatus.failure,
          errorMessage: error.toString(),
          // Keep existing data if available
          homeData: state.homeData,
        ));
      }
    }
  }
}

