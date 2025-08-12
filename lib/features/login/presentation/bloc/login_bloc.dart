import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/validators.dart';
import '../../repository/login_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository loginRepository;

  LoginBloc(this.loginRepository) : super(LoginInitial()) {
    on<LoginEmailChanged>((event, emit) {
      emit(state.copyWith(
        email: event.email,
        isEmailValid: Validators.isValidEmail(event.email),
      ));
    });

    on<LoginPasswordChanged>((event, emit) {
      emit(state.copyWith(
        password: event.password,
        isPasswordValid: Validators.isValidPassword(event.password),
      ));
    });

    on<LoginSubmitted>((event, emit) async {
      if (!state.isEmailValid || !state.isPasswordValid) {
        emit(state.copyWith(errorMessage: "Invalid email or password format"));
        return;
      }

      emit(LoginLoading());
      final success = await loginRepository.login(state.email, state.password);
      if (success) {
        emit(LoginSuccess());
      } else {
        emit(LoginFailure("Login failed. Try again."));
      }
    });
  }
}
