import 'package:flutter/material.dart';
import '../data/wishlist.dart';
import '../models/book.dart';
import 'book_details_page.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    final items = Wishlist.items;

    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist")),
      body: items.isEmpty
          ? const Center(
              child: Text(
                "Your Wishlist is Empty",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final Book book = items[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(book.cover,
                          width: 50, height: 70, fit: BoxFit.cover),
                    ),
                    title: Text(book.title,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(book.author),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          Wishlist.remove(book);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${book.title} removed")),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookDetailsPage(book: book),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
