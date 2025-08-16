
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:task_get_post/feature/home/data/repo/repo.dart';

import '../../../../core/network/api_service.dart';
import '../model/login_model.dart';
import '../model/signup_model.dart';

class HomeRepoImpl implements HomeRepo{
  final ApiService apiService;
  HomeRepoImpl(this.apiService);
  @override
  Future<Either<String, login_model>> fetchLogin({required Map<String,dynamic> data})async {
    try {
      Map<String,dynamic> json = await apiService.get(endpoint: "auth/login",
          data: data);


      Map<String,dynamic> result = (json["user"] );

      return Right(login_model.fromJson(result));
    } catch (e) {
      log("Error in fetchSignUp repo:$e");
      return Left(e.toString());
    }
  }



  @override
  Future<Either<String, SignupModel>>  fetchSignUp({required Map<String,dynamic> data}) async {
    try {
       Map<String, dynamic>json =await apiService.post(
        endpoint: "auth/signUp",

        data: data,
      );
      Map<String,dynamic> result = (json["user"] );

      return Right(SignupModel.fromJson(result));

    } catch (e) {
       log("Error in fetchSignUp repo:$e");

       return Left(e.toString());
    }
  }
}




