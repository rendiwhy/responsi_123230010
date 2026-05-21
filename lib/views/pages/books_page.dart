import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/api_controller.dart';
import '../../controllers/auth_controller.dart';

class BooksPage extends StatelessWidget {
  BooksPage({super.key});
  final ApiController apiC = Get.find<ApiController>();
  final AuthController authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Books'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed('/profile'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authC.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (apiC.isLoadingBooks.value)
          return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: apiC.books.length,
          itemBuilder: (context, index) {
            final book = apiC.books[index];
            return ListTile(
              leading: Image.network(book.cover, width: 50, fit: BoxFit.cover),
              title: Text(book.title),
              subtitle: Text('Released: ${book.releaseDate}'),
              onTap: () => Get.toNamed('/detail_book', arguments: book),
            );
          },
        );
      }),
    );
  }
}
