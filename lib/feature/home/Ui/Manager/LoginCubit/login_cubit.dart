
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:task_get_post/feature/home/Ui/Manager/LoginCubit/login_state.dart';
import 'package:task_get_post/feature/home/data/model/login_model.dart';
import 'package:task_get_post/feature/home/data/repo/repo.dart';

class LoginCubit extends Cubit<LoginState>{

  final HomeRepo homeRepo;
  LoginCubit({required this.homeRepo}) : super(LoginInitial());

  Future<void>login ({
    required String userData,
    required String password,
})async {

    emit(LoginLoading());

    Either<String ,login_model>result=await homeRepo.fetchLogin(
        data: {
  "userData": userData,
  "password": password,
  }
  );


    result.fold((error)=>emit(LoginFailure(error)),

            (user)=>emit(LoginSuccess(user )));

  }
}



