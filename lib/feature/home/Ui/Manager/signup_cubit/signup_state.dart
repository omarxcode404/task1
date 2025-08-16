


import 'package:equatable/equatable.dart';
import 'package:task_get_post/feature/home/data/model/signup_model.dart';

abstract class SignUpState extends Equatable {
  const SignUpState();
  @override
  List<Object> get props => [];
}



class SignUpInitial extends SignUpState {}
class SignUpLoading extends SignUpState {}
class SignUpSuccess extends SignUpState {
final SignupModel user;

  SignUpSuccess( this.user);

  @override
  List<Object> get props => [user];
}



class SignUpFailure extends SignUpState {
  final String errorMessage;

  SignUpFailure(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];


}




































// part of 'SignUpCubit.dart';
//
// @immutable
// sealed class UserState {}
//
// final class UserInitial extends UserState {}
// final class SignUpLoading extends UserState {}
// final class SignUpFailure extends UserState {
//   final String errMessage;
//
//   SignUpFailure({required this.errMessage});
// }
//
// final class SignUpSuccess extends UserState {
//   final String message;
//
//   SignUpSuccess({required this.message});
// }
