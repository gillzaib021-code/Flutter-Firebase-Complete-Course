import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:flutter/material.dart';
import 'package:complete_authentication_screen/utils/utils.dart';


class AddFirestoreData extends StatefulWidget {
  const AddFirestoreData({super.key});

  @override
  State<AddFirestoreData> createState() => _AddFirestoreDataState();
}

class _AddFirestoreDataState extends State<AddFirestoreData> {
  final postcontroller=TextEditingController();
  bool isloading=false;
  final fireStore = FirebaseFirestore.instance.collection('users');
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add firestore data'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 50,),
        
            TextFormField(
              controller: postcontroller,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter your post?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),
            ),

             SizedBox(height: 30,),

             RoundButton(title: 'Add',
             isloading: isloading,
                
              onTap: (){
                  setState(() {
                  isloading=true;
                  });
                   
                   String id=DateTime.now().microsecondsSinceEpoch.toString();
                   fireStore.doc(id).set({
                      'title':postcontroller.text.toString(),
                      'id':id,
                   }).then((value){

                    setState(() {
                  isloading=false;
                  });

                    Utils().toastMessage('Post added');

                   }).onError((error,stackTrace){
                    setState(() {
                  isloading=false;
                  });
                         
                         Utils().toastMessage(error.toString());
                   });
                

             }),
          ],
        ),
      ),
    );
  }


  
}