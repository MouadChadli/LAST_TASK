import '../models/book.dart';

class Wishlist {
  static final List<Book> _items = [];

  static List<Book> get items => _items;

  static void add(Book book) {
    if (!_items.contains(book)) {
      _items.add(book);
    }
  }

  static void remove(Book book) {
    _items.remove(book);
  }

  static bool contains(Book book) {
    return _items.contains(book);
  }
}
