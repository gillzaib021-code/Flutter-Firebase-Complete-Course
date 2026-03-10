// import 'package:complete_authentication_screen/auth/verify_code.dart';
// import 'package:complete_authentication_screen/utils/utils.dart';
// import 'package:complete_authentication_screen/widgets/round_button.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class LoginWithPhoneNumber extends StatefulWidget {
//   const LoginWithPhoneNumber({super.key});

//   @override
//   State<LoginWithPhoneNumber> createState() => _LoginWithPhoneNumberState();
// }

// class _LoginWithPhoneNumberState extends State<LoginWithPhoneNumber> {

//   bool loading=false;
//   final phonenumbercontroller=TextEditingController();
//   final auth=FirebaseAuth.instance;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Verify Information', style: TextStyle(fontWeight: FontWeight.bold),),
//         backgroundColor: Colors.green,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             SizedBox(height: 30,),
//             TextFormField(
//                 controller: phonenumbercontroller,
//                decoration: InputDecoration(
//                 hintText: '+92XXXXXXXXXX',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20)
//                 ),
//                ),
//             ),
//             SizedBox(height: 50,),

//             RoundButton(title: 'Login', onTap: (){

//               setState(() {
//                 loading=true;
//               });
                
//                auth.verifyPhoneNumber(
//                 phoneNumber: phonenumbercontroller.text,
//                 verificationCompleted: (_){
//                     setState(() {
//                 loading=false;
//               });
                
//                 },
//                  verificationFailed: (e){
//                   Utils().toastMessage(e.toString());
//                  },
//                   codeSent: (String verificationId, int? token){
//                     Navigator.push(context, MaterialPageRoute(builder: (context)=>VerifyCode(verificationId: verificationId,)));
//                      setState(() {
//                 loading=false;
//               });
                
//                   },
//                    codeAutoRetrievalTimeout:(e){
//                      Utils().toastMessage(e.toString());
//                      setState(() {
//                 loading=false;
//               });
                
//                    }
//                    );

//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:complete_authentication_screen/auth/verify_code.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginWithPhoneNumber extends StatefulWidget {
  const LoginWithPhoneNumber({super.key});

  @override
  State<LoginWithPhoneNumber> createState() =>
      _LoginWithPhoneNumberState();
}

class _LoginWithPhoneNumberState
    extends State<LoginWithPhoneNumber> {

  bool loading = false;
  final phonenumbercontroller = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Verify Information',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// 🔥 FIXED TEXTFIELD
            TextFormField(
              controller: phonenumbercontroller,
              keyboardType: TextInputType.phone, // ✅ ADDED
              decoration: InputDecoration(
                hintText: '3001234567', // ✅ REMOVE +92
                prefixText: '+92 ', // ✅ ADD COUNTRY CODE
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 50),

            RoundButton(
              title: 'Login',
              isloading: loading,
              onTap: () {

                if (phonenumbercontroller.text.isEmpty) {
                  Utils().toastMessage("Enter phone number");
                  return;
                }

                setState(() {
                  loading = true;
                });

                /// 🔥 FIXED PHONE FORMAT
                String phone =
                    '+92${phonenumbercontroller.text.trim()}';

                auth.verifyPhoneNumber(
                  phoneNumber: phone, // ✅ FIXED HERE

                  verificationCompleted:
                      (PhoneAuthCredential credential) async {
                    await auth.signInWithCredential(credential);
                    setState(() {
                      loading = false;
                    });
                  },

                  verificationFailed:
                      (FirebaseAuthException e) { // ✅ FIXED
                    setState(() {
                      loading = false;
                    });
                    Utils().toastMessage(
                        e.message.toString());
                  },

                  codeSent: (String verificationId,
                      int? resendToken) {
                    setState(() {
                      loading = false;
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            VerifyCode(
                                verificationId:
                                    verificationId),
                      ),
                    );
                  },

                  codeAutoRetrievalTimeout:
                      (String verificationId) {
                    setState(() {
                      loading = false;
                    });
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}