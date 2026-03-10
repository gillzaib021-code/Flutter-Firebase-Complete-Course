import 'dart:io';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:complete_authentication_screen/widgets/round_button.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadImageScreen extends StatefulWidget {
  const UploadImageScreen({super.key});

  @override
  State<UploadImageScreen> createState() => _UploadImageScreenState();
}

class _UploadImageScreenState extends State<UploadImageScreen> {
    

    bool loading=false;
  File? _image;
  final picker = ImagePicker();

  firebase_storage.FirebaseStorage storage=firebase_storage.FirebaseStorage.instance;

  DatabaseReference databaseref=FirebaseDatabase.instance.ref('Post');


  Future getimagegallery() async {
    final pickedfile = await picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedfile != null) {
        _image = File(pickedfile.path);
      } else {
        print('No image picked');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Image'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Center(
              child: InkWell(
                onTap: () {
                  getimagegallery();
                },
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: _image == null
                      ? const Center(
                          child: Icon(Icons.browse_gallery, size: 40),
                        )
                      : Image.file(
                          _image!,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            RoundButton(
              title:'uploaded image', isloading: loading,
              onTap: ()async {
                setState(() {
                  loading=true;
                });
                
                if (_image == null) {
                  Utils().toastMessage('Please select an image');
                  setState(() {
                    loading=false;
                  });
                  return;
                }
                   
              firebase_storage.Reference ref= firebase_storage.FirebaseStorage.instance.ref('/foldername/'+ DateTime.now().millisecondsSinceEpoch.toString());
              firebase_storage.UploadTask uploadTask= ref.putFile(_image!);


                 Future.value(uploadTask).then((value)async{       
                       var newurl= await ref.getDownloadURL();
                databaseref.child('1').set({
                  'id':'1234',
                  'title':newurl.toString(),
                }).then((value) {
                   setState(() {
                     loading=false;
                   });

                    Utils().toastMessage('Uploaded image sucessfully');

                }).onError((error, stackTrace) {
                   setState(() {
                     loading=false;
                   });
                    Utils().toastMessage(error.toString());
                });
                     
                }).onError((error, stackTrace) {
                  Utils().toastMessage(error.toString());

                  setState(() {
                     loading=false;
                   });
                });
                
                   
              }

            ),

          ],
        ),
      ),
    );
  }
}