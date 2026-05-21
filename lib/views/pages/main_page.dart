import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'books_page.dart';
import 'spells_page.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});
  final RxInt currentIndex = 0.obs;
  final List<Widget> pages = [BooksPage(), SpellsPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: currentIndex.value,
          onTap: (i) => currentIndex.value = i,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Books'),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_fix_high),
              label: 'Spells',
            ),
          ],
        ),
      ),
    );
  }
}
