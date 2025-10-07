import 'package:flutter/material.dart';
import 'package:google_books/features/book_home/view/book_home_screen.dart';
import 'package:google_books/features/book_home/view/newest/best_seller_list_view_item.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CustomSearchTextField(),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return BestSellerListViewItem();
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10);
                },
                itemCount: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomSearchTextField extends StatelessWidget {
  const CustomSearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: "Search",
        suffixIcon: Opacity(opacity: 0.5, child: Icon(Icons.search)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
