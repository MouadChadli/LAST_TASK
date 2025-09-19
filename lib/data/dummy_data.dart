import '../models/book.dart';
import '../models/vendor.dart';
import '../models/author.dart';

final List<Book> dummyBooks = [
  Book(
    title: "The Flutter Journey",
    author: "John Doe",
    cover: "assets/book/book1.webp",
  ),
  Book(
    title: "Dart in Action",
    author: "Jane Smith",
    cover: "assets/book/book2.webp",
  ),
];

final List<Vendor> dummyVendors = [
  Vendor(
    name: "BookStore A",
    logo: "assets/vendors/vendor1.webp",
  ),
  Vendor(
    name: "BookStore B",
    logo: "assets/vendors/vendor2.webp",
  ),
];

final List<Author> dummyAuthors = [
  Author(
    name: "John Doe",
    photo: "assets/authors/author1.webp",
  ),
  Author(
    name: "Jane Smith",
    photo: "assets/authors/author2.webp",
  ),
];
