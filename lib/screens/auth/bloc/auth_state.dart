part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthState extends Equatable {
  const AuthState({this.status = AuthStatus.initial, this.message = ''});

  final AuthStatus status;
  final String message;

  @override
  List<Object?> get props => [status, message];
}
