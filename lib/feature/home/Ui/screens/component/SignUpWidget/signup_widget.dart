import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_get_post/feature/home/Ui/Manager/signup_cubit/signup_state.dart';
import 'package:task_get_post/feature/home/Ui/screens/home_screen.dart';

import '../../../Manager/signup_cubit/SignUpCubit.dart';




class SignupWidget extends StatelessWidget {
  SignupWidget({super.key});
  TextEditingController signUpUserName = TextEditingController();
  TextEditingController signUpEmail = TextEditingController();
  TextEditingController signUpPassword = TextEditingController();
  TextEditingController signUpcPassword = TextEditingController();
  TextEditingController signUpPhone = TextEditingController();
  TextEditingController signUpAddress = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return   BlocConsumer<SignUpCubit,SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder:
              (context) => HomeScreen(userName: signUpUserName.text.trim(), userData:"")));




        } else if (state is SignUpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(state.errorMessage),
          ));
        }
      },
      builder: (context, state) {

        return  Column(mainAxisAlignment: MainAxisAlignment.start,


              children: [
                Text("Sign Up", style: TextStyle(fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),),

                SizedBox(height: 10,),
                Column(children: [
                Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                child: TextFormField(
                controller:signUpUserName ,
                decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey, width: 2

                ),
                ),
                enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey, width: 3),),

                hintText: "Enter username",
                hintStyle: TextStyle(fontSize: 15, color: Colors.white),

        labelText: " username",
        labelStyle: TextStyle(fontSize: 25, color: Colors.white),
        ),
        ),

        ),




        Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: TextFormField(
        controller: signUpEmail,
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




        Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: TextFormField(
           controller: signUpPassword,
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


                  Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                    child: TextFormField(
                      controller: signUpcPassword,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey, width: 2

                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey, width: 3),),

                        hintText: "Enter cPassword",
                        hintStyle: TextStyle(fontSize: 15, color: Colors.white),

                        labelText: "cPassword",
                        labelStyle: TextStyle(fontSize: 25, color: Colors.white),
                      ),
                    ),

                  ),


        Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: TextFormField(
        controller: signUpPhone,
        decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 2

        ),
        ),
        enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 3),),

        hintText: "Enter your phone number",
        hintStyle: TextStyle(fontSize: 15, color: Colors.white),

        labelText: " phone number",
        labelStyle: TextStyle(fontSize: 25, color: Colors.white),
        ),
        ),

        ),



        Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: TextFormField(
        controller: signUpAddress,
        decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 2

        ),
        ),
        enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 3),),

        hintText: "Enter your address",
        hintStyle: TextStyle(fontSize: 15, color: Colors.white),

        labelText: "address",
        labelStyle: TextStyle(fontSize: 25, color: Colors.white),
        ),
        ),

        ),




        ],),




                Container(width: 400, height: 50,
                  child: state is SignUpLoading?CircularProgressIndicator(): FloatingActionButton(onPressed: () {

                    context.read<SignUpCubit>().signup(userName: signUpUserName.text.trim(), email:signUpEmail.text.trim(), password:signUpPassword.text.trim(),
                        cPassword:signUpcPassword.text.trim(),
                        phone:signUpPhone.text.trim(),
                        address:signUpAddress.text.trim());
                  },

                    backgroundColor: Colors.green,

                    child: Text("Enter", style: TextStyle(fontSize: 20, color: Colors.white),),
                  ),),

                SizedBox(height: 20,),
                Row(mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,children: [Center(child: Text("Remember me?",style: TextStyle(fontSize: 14,color: Colors.white),)),
                  SizedBox(width: 150,),
                  InkWell(onTap: (){Navigator.pushNamed(context, "s3");},child: Text("Login",style: TextStyle(fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),)),
                ]),



        ]);
      },

    );
  }
}
