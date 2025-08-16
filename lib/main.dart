import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_get_post/core/network/api_service.dart';
import 'package:task_get_post/feature/home/Ui/Manager/LoginCubit/login_cubit.dart';
import 'package:task_get_post/feature/home/Ui/Manager/signup_cubit/SignUpCubit.dart';
import 'package:task_get_post/feature/home/data/repo/repo.dart';

import 'feature/home/Ui/screens/loginScreen.dart';
import 'feature/home/Ui/screens/signupScreen.dart';
import 'feature/home/data/repo/repo_impl.dart';

void main() {
  final apiService = ApiService(Dio());
  final homeRepo = HomeRepoImpl(apiService);
  runApp(task_get_post(homeRepo: homeRepo,));
}

class task_get_post extends StatelessWidget {
  final HomeRepo homeRepo;
  const task_get_post({super.key, required this.homeRepo});


  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(providers:[
      BlocProvider<SignUpCubit>(create: (context)=>SignUpCubit(homeRepo)),

      BlocProvider<LoginCubit>(create: (context)=>LoginCubit(homeRepo: homeRepo) ),



    ],
      child: MaterialApp(
       home: SignupScreen(),
        routes: {
        "s2": (context) => SignupScreen(),
          "s3": (context) => LoginScreen(),

         },
     ),
   );
  }
}
