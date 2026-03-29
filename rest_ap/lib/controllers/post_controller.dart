import 'package:get/get.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostController extends GetxController {
  var postList = <Post>[].obs;
  var isLoading = false.obs;

  final ApiService api = ApiService();

  @override
  void onInit() {
    fetchPosts();
    super.onInit();
  }

  // READ
  void fetchPosts() async {
    try {
      isLoading(true);
      var data = await api.getPosts();
      postList.value = data;
    } finally {
      isLoading(false);
    }
  }

  // CREATE
  void addPost(String title, String body) async {
    var newPost = Post(userId: 1, title: title, body: body);
    var post = await api.createPost(newPost);
    postList.insert(0, post);
  }

  // UPDATE
  void editPost(int id, String title, String body) async {
    var updated = Post(userId: 1, title: title, body: body);
    var post = await api.updatePost(id, updated);

    int index = postList.indexWhere((e) => e.id == id);
    if (index != -1) {
      postList[index] = post;
    }
  }

  // DELETE
  void removePost(int id) async {
    await api.deletePost(id);
    postList.removeWhere((e) => e.id == id);
  }
}