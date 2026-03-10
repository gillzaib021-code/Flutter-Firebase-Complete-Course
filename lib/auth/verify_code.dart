// import 'package:complete_authentication_screen/posts/post_screen.dart';
// import 'package:complete_authentication_screen/utils/utils.dart';
// import 'package:complete_authentication_screen/widgets/round_button.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class VerifyCode extends StatefulWidget {

//  final  String verificationId;
//   const VerifyCode({super.key, required this.verificationId, });

//   @override
//   State<VerifyCode> createState() => _VerifyCodeState();
// }

// class _VerifyCodeState extends State<VerifyCode> {
//   bool loading=false;
//   final verifycontroller=TextEditingController();
//   final auth=FirebaseAuth.instance;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Verify', style: TextStyle(fontWeight: FontWeight.bold),),
//         backgroundColor: Colors.green,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             SizedBox(height: 30,),
//             TextFormField(
//                 controller: verifycontroller,
//                decoration: InputDecoration(
//                 hintText: '6 digit code',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20)
//                 ),
//                ),
//             ),
//             SizedBox(height: 50,),

//             RoundButton(title: 'verify', onTap: ()async{
//                 final crendital=PhoneAuthProvider.credential(
//                   verificationId: widget.verificationId, 
//                   smsCode: verifycontroller.text.toString(),
//                   );
//                   try {
//                     await auth.signInWithCredential(crendital);

//                     Navigator.push(context, MaterialPageRoute(builder: (context)=>PostScreen()));
//                   } catch (e) {
//                    Utils().toastMessage(e.toString());
//                   }
//             }

             
                
//             )
  
        
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:complete_authentication_screen/posts/post_screen.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VerifyCode extends StatefulWidget {
  final String verificationId;

  const VerifyCode({
    super.key,
    required this.verificationId,
  });

  @override
  State<VerifyCode> createState() =>
      _VerifyCodeState();
}

class _VerifyCodeState extends State<VerifyCode> {

  bool loading = false;
  final verifycontroller = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Verify',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 30),

            TextFormField(
              controller: verifycontroller,
              keyboardType: TextInputType.number, // ✅ ADDED
              decoration: InputDecoration(
                hintText: '6 digit code',
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 50),

            RoundButton(
              title: 'Verify',
              isloading: loading,
              onTap: () async {

                if (verifycontroller.text.isEmpty) {
                  Utils().toastMessage(
                      "Enter OTP code");
                  return;
                }

                setState(() {
                  loading = true;
                });

                try {
                  final credential =
                      PhoneAuthProvider.credential(
                    verificationId:
                        widget.verificationId,
                    smsCode:
                        verifycontroller.text.trim(),
                  );

                  await auth
                      .signInWithCredential(
                          credential);

                  setState(() {
                    loading = false;
                  });

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PostScreen(),
                    ),
                  );
                } catch (e) {
                  setState(() {
                    loading = false;
                  });
                  Utils().toastMessage(
                      e.toString());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}