import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const AuthState()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<SignUpSubmitted>(_onSignUpSubmitted);
  }

  final AuthRepository _authRepository;

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthState(status: AuthStatus.loading, message: state.message));
    try {
      await _authRepository.login(email: event.email, password: event.password);
      emit(
        AuthState(status: AuthStatus.success, message: 'Вы успешно вошли'),
      );
    } on AuthException catch (error) {
      emit(AuthState(status: AuthStatus.failure, message: error.message));
    } catch (_) {
      emit(
        AuthState(
          status: AuthStatus.failure,
          message: 'Произошла ошибка. Повторите попытку позже.',
        ),
      );
    }
  }

  Future<void> _onSignUpSubmitted(
    SignUpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthState(status: AuthStatus.loading, message: state.message));
    try {
      await _authRepository.signUp(
        username: event.username,
        email: event.email,
        password: event.password,
      );
      emit(
        AuthState(status: AuthStatus.success, message: 'Аккаунт создан'),
      );
    } on AuthException catch (error) {
      emit(AuthState(status: AuthStatus.failure, message: error.message));
    } catch (_) {
      emit(
        AuthState(
          status: AuthStatus.failure,
          message: 'Произошла ошибка. Повторите попытку позже.',
        ),
      );
    }
  }
}
