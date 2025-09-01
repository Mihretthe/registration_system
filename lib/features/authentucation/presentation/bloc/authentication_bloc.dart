import 'package:bloc/bloc.dart';
import 'package:registration_system/features/authentucation/domain/usecases/login_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/logout_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/register_usecase.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_event.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {

  final LoginUsecase loginUsecase;
  final RegisterUsecase registerUsecase;
  final LogoutUsecase logoutUsecase;

  AuthenticationBloc({required this.loginUsecase, required this.logoutUsecase, required this.registerUsecase}):super(AuthenticationInitial()){
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<LogoutEvent>(_onLogOut);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthenticationState> emit) async{
    emit(AuthenticationLoading());
    final result = await loginUsecase(email: event.email, password: event.password, role: event.role);

    result.fold(
      (failure) => emit(AuthenticationFailure(message: failure.message)),
      (user) => emit(AuthenticationSuccess(user: user))
      );
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthenticationState> emit) async {
    emit(AuthenticationLoading());
    final result = await registerUsecase(email: event.email, name: event.name, password: event.password, role: event.role);
    result.fold(
      (failure) => emit(AuthenticationFailure(message: failure.message)),
      (user) => emit(AuthenticationSuccess(user: user))
      );

  }

  Future<void> _onLogOut(LogoutEvent event, Emitter<AuthenticationState> emit) async {
    emit(AuthenticationLoading());
    final result = await logoutUsecase();

    result.fold(
      (failure) => emit(AuthenticationFailure(message: failure.message)),
      (user) => emit(LogoutSuccess())
      );
  }

}