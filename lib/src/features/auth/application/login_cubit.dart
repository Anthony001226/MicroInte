import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  // Nuevo método para manejar el flujo de login
  Future<void> login(String email, String password) async {
    // 1. Emitir estado de carga
    emit(state.copyWith(status: LoginStatus.loading));

    // 2. Simular una llamada a la red
    await Future.delayed(const Duration(seconds: 2));

    // 3. Lógica de éxito o error
    if (email == 'test@test.com' && password == '123456') {
      emit(state.copyWith(status: LoginStatus.success));
    } else {
      emit(state.copyWith(
        status: LoginStatus.error,
        errorMessage: 'Invalid email or password',
      ));
    }
    // Opcional: Volver al estado inicial después de un tiempo
    await Future.delayed(const Duration(seconds: 1));
    emit(state.copyWith(status: LoginStatus.initial, errorMessage: null));
  }
}