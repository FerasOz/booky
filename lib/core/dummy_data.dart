class BookModel {
  final int id;
  final String bookName;
  final String imageUrl;
  final String author;

  BookModel({
    required this.id,
    required this.bookName,
    required this.imageUrl,
    required this.author,
  });
}

class LibraryBook {
  const LibraryBook({
    required this.book,
    required this.status,
    required this.progress,
  });

  final BookModel book;
  final String status;
  final double progress;
}

  final List<LibraryBook> libraryBooks = [
    LibraryBook(
      book: BookModel(
        id: 1,
        bookName: 'Atomic Habits',
        imageUrl: 'https://images.12min.com/GmlV8Kg48eu--iKinYaVMhb_1Qc=/630x900/filters:format(jpg):quality(90)/https%3A%2F%2Fcdn.12min.com%2Fbooks%2Fbooks_new_cover_experiment%2F60792_60792-recapa.original.png%3F1789998225',
        author: 'James Clear',
      ),
      status: 'Reading',
      progress: 0.65,
    ),
    LibraryBook(
      book: BookModel(
        id: 2,
        bookName: 'Clean Code',
        imageUrl: 'https://m.media-amazon.com/images/I/71nj3JM-igL._AC_UF894,1000_QL80_.jpg',
        author: 'Robert C. Martin',
      ),
      status: 'Reading',
      progress: 0.42,
    ),
    LibraryBook(
      book: BookModel(
        id: 3,
        bookName: 'Pragmatic Programmer',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKUyxNOkx2gPiJQtYzCyrYka7zj1Uryf6WrEoal0wLCw&s=10',
        author: 'Andrew Hunt and David Thomas',
      ),
      status: 'Want to Read',
      progress: 0,
    ),
    LibraryBook(
      book: BookModel(
        id: 4,
        bookName: '1984',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNqZTdNANrKi3u3oZESVtDk1USZy0pHTYI4Fzam-rOgFIVc3_FXNyLfo0&s=10',
        author: 'George Orwell',
      ),
      status: 'Finished',
      progress: 1,
    ),
  ];
