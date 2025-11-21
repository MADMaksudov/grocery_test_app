part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.homeData,
    this.errorMessage,
  });

  final HomeStatus status;
  final HomeData? homeData;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, homeData, errorMessage];
}

