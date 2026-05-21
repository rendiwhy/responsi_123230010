import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/book.dart';

class DetailBookPage extends StatelessWidget {
  DetailBookPage({super.key});
  final Book book = Get.arguments as Book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(book.cover, height: 250),
            const SizedBox(height: 16),
            Text(
              book.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('Release Date: ${book.releaseDate}'),
            Text('Pages: ${book.pages}'),
            const SizedBox(height: 16),
            Text(book.description, textAlign: TextAlign.justify),
          ],
        ),
      ),
    );
  }
}
