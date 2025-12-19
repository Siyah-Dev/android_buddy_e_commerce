import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthGuest()) {
    on<LoginRequested>(_login);
    on<LogoutRequested>(_logout);
  }

  void _login(LoginRequested event, Emitter<AuthState> emit) {
    if (event.email == 'user@example.com' && event.password == 'password123') {
      emit(AuthAuthenticated());
    } else {
      emit(AuthError('Invalid credentials'));
    }
  }

  void _logout(LogoutRequested event, Emitter<AuthState> emit) {
    emit(AuthGuest());
  }
}
