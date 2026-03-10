
import 'package:complete_authentication_screen/auth/login_screen.dart';
import 'package:complete_authentication_screen/posts/add_posts_screen.dart';
import 'package:complete_authentication_screen/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {

  final auth = FirebaseAuth.instance;
  final ref = FirebaseDatabase.instance.ref('Post');

  final searchFilterCtrl = TextEditingController();
  final editCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Post Screen'),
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

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              controller: searchFilterCtrl,
              decoration: InputDecoration(
                hintText: 'Search',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: FirebaseAnimatedList(
              query: ref,
              defaultChild: const Center(child: CircularProgressIndicator()),

              itemBuilder: (context, snapshot, animation, index) {

                final disc = snapshot.child('disc').value.toString();
                final cls = snapshot.child('cls').value.toString();
                final key = snapshot.key; // 🔥 IMPORTANT

                if (searchFilterCtrl.text.isEmpty ||
                    disc.toLowerCase().contains(
                        searchFilterCtrl.text.toLowerCase())) {

                  return ListTile(
                    title: Text(disc),
                    subtitle: Text(cls),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [

                        // EDIT
                        PopupMenuItem(
                          child: ListTile(
                            leading: const Icon(Icons.edit),
                            title: const Text('Edit'),
                            onTap: () {
                              Navigator.pop(context);
                              showDialogBox(disc, key!);
                            },
                          ),
                        ),

                        // DELETE
                        PopupMenuItem(
                          child: ListTile(
                            leading: const Icon(Icons.delete),
                            title: const Text('Delete'),
                            onTap: () {
                              Navigator.pop(context);

                              // ✅ FIXED DELETE
                              ref.child(key!).remove().then((value) {
                                Utils().toastMessage('Post Deleted');
                              }).onError((error, stackTrace) {
                                Utils().toastMessage(error.toString());
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return Container();
                }
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const AddPostsScreen()));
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
                Navigator.pop(context);

                // ✅ FIXED UPDATE FIELD NAME
                ref.child(id).update({
                  'disc': editCtrl.text.toString(),
                }).then((value) {
                  Utils().toastMessage('Post Updated');
                }).onError((error, stackTrace) {
                  Utils().toastMessage(error.toString());
                });
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }
}


















//stram builder working


// it is working code
          

//           Text('Streambuilder datat', style: TextStyle(fontWeight: FontWeight.bold),),

//           Expanded(
//   child: StreamBuilder<DatabaseEvent>(
//     stream: ref.onValue,
//     builder: (context, snapshot) {

//       if (snapshot.connectionState == ConnectionState.waiting) {
//         return const Center(child: CircularProgressIndicator());
//       }

//       if (!snapshot.hasData ||
//           snapshot.data!.snapshot.value == null) {
//         return const Center(child: Text("No Posts Available"));
//       }

//       Map<dynamic, dynamic> map =
//           snapshot.data!.snapshot.value as Map<dynamic, dynamic>;

//       List<Map<dynamic, dynamic>> list = [];

//       map.forEach((key, value) {
//         if (value is Map) {
//           list.add(value as Map<dynamic, dynamic>);
//         }
//       });

//       return ListView.builder(
//         itemCount: list.length,
//         itemBuilder: (context, index) {

//           return ListTile(
//             title: Text(
//               list[index]['disc']?.toString() ?? '',
//             ),
//             subtitle: Text(
//               list[index]['cls']?.toString() ?? '',
//             ),
//           );
//         },
//       );
//     },
//   ),
// ),