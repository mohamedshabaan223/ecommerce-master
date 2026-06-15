import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/domain/use%20cases/sign_in_use_case.dart';
import 'package:ecommerce/features/auth/domain/use%20cases/sign_up_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'auth_state.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.signInUseCase, this.signUpUseCase) : super(AuthInitial());

  final SignInUseCase signInUseCase;
  final SignUpUseCase signUpUseCase;
  Future<void> signIn(LoginRequest request) async {
    emit(AuthSignInLoading());
    final response = await signInUseCase(request);
    response.fold(
      (failure) => emit(AuthSigInError(message: failure.message)),
      (_) => emit(AuthSignInSuccess()),
    );
  }

  Future<void> signUp(RegisterRequest request) async {
    emit(AuthSignUpLoading());
    final response = await signUpUseCase(request);
    response.fold(
      (failure) => emit(AuthSigUpError(message: failure.message)),
      (_) => emit(AuthSignUpSuccess()),
    );
  }
}
