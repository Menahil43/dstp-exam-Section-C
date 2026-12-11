
import 'package:booknest_exam/controller/dashboard_controller.dart';
import 'package:booknest_exam/widget/bookcard_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookNestApp extends StatelessWidget {
  const BookNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DashboardController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF8F7FC),
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

// DASHBOARD SCREEN
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.currentIndex.value == 0) {
            return homeScreen(controller);
          } else if (controller.currentIndex.value == 1) {
            return savedScreen(controller);
          } else {
            return profileScreen();
          }
        }),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // HOME SCREEN
  Widget homeScreen(DashboardController controller) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 25),

          const Text(
            'Hello, Areeba Khan',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'What will you read today?',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 25),

          // SEARCH TEXTFIELD
          TextField(
            onChanged: (value) {
              controller.searchText.value = value;
            },
            decoration: InputDecoration(
              hintText: 'Search by title or author',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Discover Books',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // BOOK LIST
          Expanded(
            child: Obx(() {
              final list = controller.filteredBooks;

              if (list.isEmpty) {
                return const Center(
                  child: Text('No books found'),
                );
              }

              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return BookCard(
                    book: list[index],
                    controller: controller,
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // SAVED SCREEN
  Widget savedScreen(DashboardController controller) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 25),
          const Text(
            'Saved Books',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),

          Expanded(
            child: Obx(() {
              final list = controller.favouriteBooks;

              if (list.isEmpty) {
                return const Center(
                  child: Text('No saved books yet'),
                );
              }

              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return BookCard(
                    book: list[index],
                    controller: controller,
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // PROFILE SCREEN
  Widget profileScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 15),
          Text(
            'Areeba Khan',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text('areeba@example.com'),
        ],
      ),
    );
  }
}
