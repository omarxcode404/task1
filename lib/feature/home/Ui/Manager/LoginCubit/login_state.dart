import 'package:equatable/equatable.dart';
import 'package:task_get_post/feature/home/data/model/login_model.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}



class LoginInitial extends LoginState {}
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {
final login_model user;

  const LoginSuccess( this.user);

  @override
  List<Object> get props => [user];
}



class LoginFailure extends LoginState {
  final String errorMessage;

  const LoginFailure(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}



































// part of 'login_cubit.dart';
//
// @immutable
// sealed class LoginState {}
//
// final class LoginInitial extends LoginState {}
// final class LoginLoading extends LoginState {}
// final class LoginSuccess extends LoginState {
//   final String message;
//
//   LoginSuccess({required this.message});
// }
// final class LoginFailure extends LoginState {
//   final String errMessage;
//
//   LoginFailure({required this.errMessage});
// }