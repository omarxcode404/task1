import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Manager/signup_cubit/SignUpCubit.dart';
import 'component/HomeWidget/home_widgets.dart';





class HomeScreen extends StatelessWidget {
  final String userName;
  final String userData ;

   HomeScreen({super.key,
     required this.userName, required this.userData,
  });


  @override
  Widget build(BuildContext context,) {
    return Scaffold(
      body: HomeWidgets(userName: userName,
        userData: userData,
      ),








    );
  }
}
