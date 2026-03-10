import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AddPostsScreen extends StatefulWidget {
  const AddPostsScreen({super.key});

  @override
  State<AddPostsScreen> createState() => _AddPostsScreenState();
}

class _AddPostsScreenState extends State<AddPostsScreen> {

 final postcontroller=TextEditingController();
  bool isloading=false;
  final databaseRef=FirebaseDatabase.instance.ref('Post');
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Post'),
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

                   
                   String cls=DateTime.now().millisecond.toString();
                

              databaseRef.child(cls).set({
                  'disc':postcontroller.text.toString(),
                  'cls':cls,
              }).then((value){
                  Utils().toastMessage('Post added');

                  setState(() {
                  isloading=false;
                  });
                 
              }).onError((error, stackTrace) {
                 Utils().toastMessage(error.toString());

                 setState(() {
                  isloading=false;
                  });
              });
             }),
          ],
        ),
      ),
    );
  }


  
}