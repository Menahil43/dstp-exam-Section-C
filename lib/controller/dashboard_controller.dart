import 'package:booknest_exam/model/book_model.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  var currentIndex = 0.obs;
  var searchText = ''.obs;
  var savedBooks = <int>[1].obs;

  final books = <Book>[
    Book(
      id: 1,
      title: 'The Silent Forest',
      author: 'Daniel Brooks',
      image: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=200',
      rating: 4.7,
    ),
    Book(
      id: 2,
      title: 'The Hidden Forest',
      author: 'Sana Riaz',
      image: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=200',
      rating: 4.3,
    ),
    Book(
      id: 3,
      title: 'The Golden Forest',
      author: 'Rosa Lin',
      image: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=200',
      rating: 5.0,
    ),
    Book(
      id: 4,
      title: 'The Last Forest',
      author: 'Arif Nasir',
      image: 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=200',
      rating: 4.2,
    ),
  ];

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void toggleFavourite(int id) {
    if (savedBooks.contains(id)) {
      savedBooks.remove(id);
    } else {
      savedBooks.add(id);
    }
  }

  List<Book> get filteredBooks {
    return books.where((book) {
      return book.title.toLowerCase().contains(
            searchText.value.toLowerCase(),
          ) ||
          book.author.toLowerCase().contains(
            searchText.value.toLowerCase(),
          );
    }).toList();
  }

  List<Book> get favouriteBooks {
    return books
        .where((book) => savedBooks.contains(book.id))
        .toList();
  }
}