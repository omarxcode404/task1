import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../Manager/LoginCubit/login_cubit.dart';
import '../../../Manager/LoginCubit/login_state.dart';
import '../../home_screen.dart';






class LoginWidgets extends StatelessWidget {
  TextEditingController loginuserData = TextEditingController();
  TextEditingController loginpassword = TextEditingController();

  @override
  Widget build(BuildContext context) {

  return BlocConsumer<LoginCubit,LoginState>(
        listener: (context, state) {
      if (state is LoginSuccess) {
        Navigator.pushReplacement(context,MaterialPageRoute(
            builder: (context)=>HomeScreen(userData: loginuserData.text.trim(), userName: '',)));



      } else if (state is LoginFailure) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(state.errorMessage),
        ));
      }
    },
    builder: (context, state) {

    return Column(mainAxisAlignment: MainAxisAlignment.start,

    children: [
    SizedBox(height: 20,),
    Text("Login", style: TextStyle(fontSize: 40,
    fontWeight: FontWeight.w600,
    color: Colors.white),),

    SizedBox(height: 90,),


    Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    child: TextFormField(
    controller: loginuserData,
    decoration: InputDecoration(
    focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey, width: 2

    ),
    ),
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey, width: 3),),

    hintText: "Enter Email",
    hintStyle: TextStyle(fontSize: 15, color: Colors.white),

    labelText: " Email",
    labelStyle: TextStyle(fontSize: 25, color: Colors.white),
    ),
    ),

    ),


    SizedBox(height: 10,),


    Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    child: TextFormField(
    controller:loginpassword,
    decoration: InputDecoration(
    focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey, width: 2

    ),
    ),
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.grey, width: 3),),

    hintText: "Enter Password",
    hintStyle: TextStyle(fontSize: 15, color: Colors.white),

    labelText: "password",
    labelStyle: TextStyle(fontSize: 25, color: Colors.white),
    ),
    ),

    ),
    SizedBox(height: 40,),


      Container(width: 400, height: 50,
        child: state is LoginLoading?CircularProgressIndicator(): FloatingActionButton(onPressed: () {

          context.read<LoginCubit>().login(userData: loginuserData.text.trim(), password: loginpassword.text.trim());





        }, backgroundColor: Colors.green,

    child: Text("Enter", style: TextStyle(fontSize: 20, color: Colors.white),),
    ),),
    SizedBox(height: 20,),
    Row(mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,children: [Center(child: Text("Remember me?",style: TextStyle(fontSize: 14,color: Colors.white),)),
    SizedBox(width: 150,),
    InkWell(onTap: (){Navigator.pushNamed(context, "s2");},child: Text("Signup",style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),)),
    ]),

    ]
    );
    });


    }
  }
