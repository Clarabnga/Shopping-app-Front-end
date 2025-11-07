
import 'login_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository _loginRepository;

  LoginBloc({required LoginRepository loginRepository})
      : _loginRepository = loginRepository,
        super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginButtonPressed);
    on<RegisterButtonPressed>(_onRegisterButtonPressed);
  }

  Future<void> _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try{
      await _loginRepository.login(email: event.email, password: event.password);
      emit(LoginSuccess());
    }catch(e){
      emit(LoginFailure(error: e.toString()));
    }
  }
  Future<void> _onRegisterButtonPressed(
    RegisterButtonPressed event,
    Emitter<LoginState> emit
  )async{
    emit(LoginLoading());
    try{
      await _loginRepository.register(email: event.email, password: event.password, name: event.name);
      emit(LoginSuccess());
    }catch(e){
      emit(LoginFailure(error: e.toString()));
    }
  }
}
