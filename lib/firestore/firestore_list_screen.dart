import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_authentication_screen/auth/login_screen.dart';
import 'package:complete_authentication_screen/firestore/add_firestore_data.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirestoreListScreen extends StatefulWidget {
  const FirestoreListScreen({super.key});

  @override
  State<FirestoreListScreen> createState() => _FirestoreListScreenState();
}

class _FirestoreListScreenState extends State<FirestoreListScreen> {
   final auth = FirebaseAuth.instance;
 
  final searchFilterCtrl = TextEditingController();
  final editCtrl = TextEditingController();
  final fireStore = FirebaseFirestore.instance.collection('users').snapshots();

  CollectionReference ref=FirebaseFirestore.instance.collection('users');
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('firestore Data Screen'),
        centerTitle: true,
        backgroundColor: Colors.green,
        actions: [
          IconButton(
              onPressed: () {
                auth.signOut().then((value) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()));
                }).onError((error, stackTrace) {
                  Utils().toastMessage(error.toString());
                });
              },
              icon: const Icon(Icons.logout))
        ],
      ),

      body: Column(
        children: [

          

          const SizedBox(height: 20),


          StreamBuilder<QuerySnapshot>(
            stream: fireStore, 
            builder: (BuildContext context,AsyncSnapshot<QuerySnapshot> snapshots){

             if (snapshots.connectionState==ConnectionState.waiting) 
               return CircularProgressIndicator();
             
             if (snapshots.hasError) 
               return Text('Some error in the code');
             
             

              return Expanded(
            child:ListView.builder(
              itemCount: snapshots.data?.docs.length ?? 0,
              itemBuilder: (context, index){
                return ListTile(
                  onTap: () {
                      ref.doc(snapshots.data!.docs[index]['id'].toString()).update({
                        'title':'zaib gill studio',

                      }).then((value){
                         Utils().toastMessage('Updated');
                      }).onError((error, stackTrace) {
                        Utils().toastMessage(error.toString());
                      });

                      ref.doc(snapshots.data!.docs[index]['id'].toString()).delete();
                  },
                  title: Text(snapshots.data!.docs[index]['title'].toString()),
                  subtitle: Text(snapshots.data!.docs[index]['id'].toString()),
                );
              }
              )
          );
            }
            ),

          
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const AddFirestoreData()));
        },
        child: const Icon(Icons.add, color: Colors.green),
      ),
    );
  }

  // ✅ FIXED DIALOG FUNCTION
  Future<void> showDialogBox(String title, String id) async {

    editCtrl.text = title;

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Update'),
          content: TextField(
            controller: editCtrl,
            decoration: const InputDecoration(
              hintText: 'Edit here',
            ),
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {
  
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
