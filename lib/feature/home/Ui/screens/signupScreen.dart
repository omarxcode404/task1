
import 'package:flutter/material.dart';

import 'component/SignUpWidget/signup_widget.dart';




class SignupScreen extends StatelessWidget {
  TextEditingController signUpUserName = TextEditingController();
  TextEditingController signUpEmail = TextEditingController();
  TextEditingController signUpPassword = TextEditingController();
  TextEditingController signUpcPassword = TextEditingController();
  TextEditingController signUpPhone = TextEditingController();
  TextEditingController signUpAddress = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white24,
        body:SignupWidget()



    );
  }
}
