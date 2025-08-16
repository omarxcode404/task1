
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:task_get_post/feature/home/Ui/Manager/signup_cubit/signup_state.dart';
import 'package:task_get_post/feature/home/data/model/signup_model.dart';
import '../../../data/repo/repo.dart';


class SignUpCubit extends Cubit<SignUpState>{

  final HomeRepo homeRepo;

  SignUpCubit(this.homeRepo) : super(SignUpInitial() );

  Future<void> signup({
    required String userName,
    required String email,
    required String password,
    required String cPassword,
    required String phone,
    required String address,
  }) async {
    emit(SignUpLoading() );
    Either<String, SignupModel> result = await homeRepo.fetchSignUp(
      data: {
          "userName": userName,
          "email": email,
          "password": password,
          "cPassword": cPassword,
          "address": address,
          "phone": phone,


      },
    );
    result.fold(
      (error) {
        emit(SignUpFailure(error));
      },
      (user) {
        emit(SignUpSuccess(user ) );
      },
    );

  }



}






































// part 'signup_state.dart';
//
// class UserCubit extends Cubit<UserState> {
//   UserCubit() : super(UserInitial());
//   TextEditingController signUpUserName = TextEditingController();
//   TextEditingController signUpEmail = TextEditingController();
//   TextEditingController signUpPassword = TextEditingController();
//   TextEditingController signUpcPassword = TextEditingController();
//   TextEditingController signUpPhone = TextEditingController();
//   TextEditingController signUpAddress = TextEditingController();
//
//
//   signup() async {
//     try {
//       emit(SignUpLoading());
//       final response = await Dio().post(
//           "https://restaurant-project-kappa.vercel.app/auth/signUp",
//           data: {
//
//         "userName": signUpUserName.text,
//         "email": signUpEmail.text,
//         "password": signUpPassword.text,
//         "cPassword": signUpcPassword.text,
//         "address": signUpAddress.text,
//         "phone": signUpPhone.text,
//
//       }
//       );
//       emit(SignUpSuccess(message: ""));
//       print(response);
//     } catch (e) {
//       emit(SignUpFailure(errMessage: e.toString()));
//       print(e);
//     }
//   }
// }