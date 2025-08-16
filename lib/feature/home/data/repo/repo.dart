import 'package:dartz/dartz.dart';

import '../model/login_model.dart';
import '../model/signup_model.dart';

abstract class HomeRepo{

  Future<Either<String, login_model>> fetchLogin({required Map<String,dynamic> data});

  Future<Either<String, SignupModel>> fetchSignUp({required Map<String,dynamic> data});



}