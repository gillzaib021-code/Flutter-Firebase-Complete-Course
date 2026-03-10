import 'package:complete_authentication_screen/auth/login_screen.dart';
import 'package:complete_authentication_screen/posts/post_screen.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

   final _formkey=GlobalKey<FormState>();
  final emailcontroller=TextEditingController();
  final passwordcontroller=TextEditingController();

  bool isloading=false;


 final FirebaseAuth _auth=FirebaseAuth.instance;


 void  Signup(){
   setState(() {
                  isloading=true;
                });
                _auth.createUserWithEmailAndPassword(
                  email: emailcontroller.text.toString(),
                   password: passwordcontroller.text.toString(),
                   ).then((value) {
                     setState(() {
                       isloading=false;
                     });
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>PostScreen()));
                   }).onError((error, stackTrace) {
                   Utils().toastMessage(error.toString());
                   setState(() {
                     isloading=false;
                   });
                   });
                   
 }
  @override
  void dispose() {
  
    super.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        backgroundColor: Colors.green,
        
        title: Text('Signup Screen',),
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


            RoundButton(title: 'Sign Up',
            isloading: isloading,
            onTap: () {
              if (_formkey.currentState!.validate()) {

              Signup();
              }
            },
            ),

            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("if you have an account!"),
                TextButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                }, child: Text('Login'))
              ],
            )
            
          ],
        ),
      ),

    );
  }
}