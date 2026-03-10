import 'dart:math';

import 'package:complete_authentication_screen/auth/login_with_phone_number.dart';
import 'package:complete_authentication_screen/auth/signup_screen.dart';
import 'package:complete_authentication_screen/posts/post_screen.dart';
import 'package:complete_authentication_screen/ui/forgot_password.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

bool isloading=false;
   final _formkey=GlobalKey<FormState>();
  final emailcontroller=TextEditingController();
  final passwordcontroller=TextEditingController();


  final _auth=FirebaseAuth.instance;
  @override
  void dispose() {
  
    super.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose(); 
  }

  void login(){
    setState(() {
      isloading=true;
    });
    _auth.createUserWithEmailAndPassword(
                  email: emailcontroller.text.toString(),
                   password: passwordcontroller.text.toString(),
                   ).then((value) {
                    Utils().toastMessage(value.user!.email.toString());
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>PostScreen()));
                     setState(() {
                      isloading=false;
                    });
                   }).onError((error, stackTrace) {
                    debugPrint(e.toString());
                   Utils().toastMessage(error.toString());
                   setState(() {
                     isloading=false;
                   });
                   });
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.green,
        
        title: Text('Login Screen',),
        centerTitle: true,
    
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
    
           Form(
            key: _formkey,
            child: Column(
            children: [
    
              TextFormField(
                keyboardType: TextInputType.emailAddress,
            controller: emailcontroller,
            decoration: InputDecoration(
              hintText: 'Email',
              label: Text('Eamil'),
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.email),
            
            ),
            validator: (value) {
              if (value==null ||value.isEmpty) {
                return 'required field';
              }
              return null;
            },
            
           ),
    
           SizedBox(height: 20,),
    
           TextFormField(
            keyboardType: TextInputType.visiblePassword,
            controller: passwordcontroller,
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'password',
              label: Text('password'),
              
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.lock),
            ),
            validator: (value) {
              if (value==null ||value.isEmpty) {
                return 'required field';
              }
              return null;
            },
           ),
    
    
            ],
           )
           ),
    
    
    
            SizedBox(height: 30,),
    
    
            RoundButton(title: 'Login',
            isloading: isloading,
            onTap: () {
              if (_formkey.currentState!.validate()) {
                login();
              }
            },
            ),

             
             Align(
              alignment: Alignment.bottomRight,
               child: TextButton(onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
               }, child: Text('forget password')),
             ),
    
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account"),
                TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
                }, child: Text('Sign Up'))
              ],
            ),

            InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginWithPhoneNumber()));
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 40),
                    child: Row(
                      children: [
                        Icon(Icons.phone),
                        SizedBox(width: 10,),
                        Text('Login with phone number', style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16,
                        ),
                        ),
                      ],
                    ),
                  )
                ),
              ),
            ),
            
          ],
        ),
      ),
    
    );
  }
}