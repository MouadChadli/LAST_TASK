import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class VendorsPage extends StatelessWidget {
  const VendorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vendors")),
      body: ListView.builder(
        itemCount: dummyVendors.length,
        itemBuilder: (context, index) {
          final vendor = dummyVendors[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(vendor.logo),
            ),
            title: Text(vendor.name),
          );
        },
      ),
    );
  }
}
