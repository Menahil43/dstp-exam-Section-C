import 'package:booknest_exam/controller/dashboard_controller.dart';
import 'package:booknest_exam/model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final DashboardController controller;

  const BookCard({
    super.key,
    required this.book,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // NETWORK IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                book.image,
                height: 100,
                width: 65,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    width: 65,
                    color: Colors.deepPurple.shade100,
                    child: const Icon(Icons.book),
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            // BOOK DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    book.author,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 18,
                      ),
                      Text('${book.rating}'),
                    ],
                  ),
                ],
              ),
            ),

            // BOOKMARK BUTTON
            Obx(
              () => IconButton(
                onPressed: () {
                  controller.toggleFavourite(book.id);
                },
                icon: Icon(
                  controller.savedBooks.contains(book.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: Colors.deepPurple,
                  size: 27,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
