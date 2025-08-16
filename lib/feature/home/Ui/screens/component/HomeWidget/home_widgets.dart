import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class HomeWidgets extends StatelessWidget {
  const HomeWidgets({super.key, required this.userName, required this.userData,});
  final String userName;
  final String userData ;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center,children: [
      SizedBox(width: double.infinity, height: 60),
      Text("Hello,  $userName $userData",
          textAlign: TextAlign.center,
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),



    ],);
  }
}
