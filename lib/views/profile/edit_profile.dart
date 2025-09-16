import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:thread_clone/controllers/profile_controller.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {

  final ProfileController controller = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        actions: [
          TextButton(onPressed: () {}, child: const Text("Done"),)
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                const CircleAvatar(
                  radius: 65,
                  backgroundImage: AssetImage("assets/images/avatar.png"),
                ),
                IconButton(
                  onPressed: () {
                    controller.pickImage();
                  }, 
                  icon: const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white60,
                    child: Icon(Icons.edit),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20,),
            TextFormField(
              //controller: textEditingController,
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                hintText: "Enter your description",
                label: Text("Description"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
