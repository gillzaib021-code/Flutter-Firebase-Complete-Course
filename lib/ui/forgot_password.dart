import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {

    final emailctrl=TextEditingController();

    final auth=FirebaseAuth.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot password'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 30,),
            TextFormField(
              controller: emailctrl,
              decoration: InputDecoration(
                hintText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
        
            SizedBox(height: 30,),
            RoundButton(
              title: 'Forget', 
              onTap: (){
                auth.sendPasswordResetEmail(email: emailctrl.text.toString()).then((value){
                        Utils().toastMessage('we have send you email to recover password, please check email');
                }).onError((error, stackTrace) {
                  Utils().toastMessage(error.toString());
                });
              }
              )
          ],
        ),
      ),
    );
  }
}