import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/book.dart';
import '../models/spell.dart';

class ApiController extends GetxController {
  RxList<Book> books = <Book>[].obs;
  RxList<Spell> spells = <Spell>[].obs;
  RxBool isLoadingBooks = true.obs;
  RxBool isLoadingSpells = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
    fetchSpells();
  }

  Future<void> fetchBooks() async {
    try {
      final response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/books'),
      );
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        books.value = data.map((e) => Book.fromJson(e)).toList();
      }
    } finally {
      isLoadingBooks.value = false;
    }
  }

  Future<void> fetchSpells() async {
    try {
      final response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'),
      );
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        spells.value = data.map((e) => Spell.fromJson(e)).toList();
      }
    } finally {
      isLoadingSpells.value = false;
    }
  }
}
