part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthSignInLoading extends AuthState {}

final class AuthSignInSuccess extends AuthState {}

final class AuthSigInError extends AuthState {
  final String message;

  AuthSigInError({required this.message});
}

final class AuthSignUpLoading extends AuthState {}

final class AuthSignUpSuccess extends AuthState {}

final class AuthSigUpError extends AuthState {
  final String message;

  AuthSigUpError({required this.message});
}
