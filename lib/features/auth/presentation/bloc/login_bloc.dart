import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:findoc/core/validators.dart';
import 'package:findoc/features/auth/data/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;
  LoginBloc(this.authRepository) : super(const LoginState()) {
    on<LoginEmailChanged>((e, emit) => emit(_mapChanged(email: e.email)));
    on<LoginPasswordChanged>(
      (e, emit) => emit(_mapChanged(password: e.password)),
    );
    on<LoginPasswordVisibilityToggled>(
      (e, emit) =>
          emit(state.copyWith(obscurePassword: !state.obscurePassword)),
    );
    on<LoginSubmitted>(_onSubmitted);
  }

  LoginState _mapChanged({String? email, String? password}) {
    final newEmail = email ?? state.email;
    final newPassword = password ?? state.password;
    final emailError = Validators.validateEmail(newEmail);
    final passwordError = Validators.validatePassword(newPassword);
    final isValid = emailError == null && passwordError == null;
    return state.copyWith(
      email: newEmail,
      password: newPassword,
      emailError: emailError,
      passwordError: passwordError,
      isValid: isValid,
      status: LoginStatus.idle,
      errorMessage: null,
    );
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    final emailError = Validators.validateEmail(state.email);
    final passwordError = Validators.validatePassword(state.password);
    if (emailError != null || passwordError != null) {
      emit(
        state.copyWith(
          emailError: emailError,
          passwordError: passwordError,
          isValid: false,
        ),
      );
      return;
    }
    emit(state.copyWith(status: LoginStatus.submitting));
    try {
      final ok = await authRepository.login(
        email: state.email,
        password: state.password,
      );
      if (ok) {
        emit(state.copyWith(status: LoginStatus.success));
      } else {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: 'Login failed',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(status: LoginStatus.failure, errorMessage: 'Error: $e'),
      );
    }
  }
}
