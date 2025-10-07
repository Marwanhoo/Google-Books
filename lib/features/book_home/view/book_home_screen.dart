import 'package:flutter/material.dart';
import 'package:google_books/features/book_home/view/newest/featured_best_seller_list_view.dart';
import 'package:google_books/features/book_home/view/programming/programming_books_list_view.dart';
import 'package:google_books/features/search/view/search_screen.dart';

class BookHomeScreen extends StatelessWidget {
  const BookHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsetsDirectional.only(end: 10.0),
        title: Text("Google Books"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => SearchScreen()));
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              sliver: SliverToBoxAdapter(
                child: Text("Programming Books",style: Theme.of(context).textTheme.bodyLarge,),
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  ProgrammingBooksListView(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Newest Seller",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            FeaturedBestSellerListView(),
          ],
        ),
      ),
    );
  }
}
