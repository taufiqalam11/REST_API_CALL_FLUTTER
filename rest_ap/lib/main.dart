
/*import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/post_controller.dart';

void main() {
  runApp(GetMaterialApp(home: Home()));
}

class Home extends StatelessWidget {
  final controller = Get.put(PostController());

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD with GetX")),
      body: Column(
        children: [
          // INPUT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: titleController, decoration: InputDecoration(hintText: "Title")),
                TextField(controller: bodyController, decoration: InputDecoration(hintText: "Body")),
                ElevatedButton(
                  onPressed: () {
                    controller.addPost(
                      titleController.text,
                      bodyController.text,
                    );
                  },
                  child: Text("Add Post"),
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                itemCount: controller.postList.length,
                itemBuilder: (context, index) {
                  var post = controller.postList[index];

                  return ListTile(
                    title: Text(post.title ?? ""),
                    subtitle: Text(post.body ?? ""),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // UPDATE
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            controller.editPost(
                              post.id!,
                              "Updated Title",
                              "Updated Body",
                            );
                          },
                        ),

                        // DELETE
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            controller.removePost(post.id!);
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}*/


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rest_ap/controllers/post_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  Home(),
    );
  }
}

class Home extends StatelessWidget {
  final controller = Get.put(PostController());

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD with GetX")),
      body: Column(
        children: [
          // INPUT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: titleController, decoration: InputDecoration(hintText: "Title")),
                TextField(controller: bodyController, decoration: InputDecoration(hintText: "Body")),
                ElevatedButton(
                  onPressed: () {
                    controller.addPost(
                      titleController.text,
                      bodyController.text,
                    );
                  },
                  child: Text("Add Post"),
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                itemCount: controller.postList.length,
                itemBuilder: (context, index) {
                  var post = controller.postList[index];

                  return ListTile(
                    title: Text(post.title ?? ""),
                    subtitle: Text(post.body ?? ""),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // UPDATE
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            controller.editPost(
                              post.id!,
                              "Updated Title",
                              "Updated Body",
                            );
                          },
                        ),

                        // DELETE
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            controller.removePost(post.id!);
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}

