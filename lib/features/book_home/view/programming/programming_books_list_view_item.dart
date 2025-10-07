import 'package:flutter/material.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';

class ProgrammingBooksListViewItem extends StatelessWidget {
  const ProgrammingBooksListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.5 / 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          image: DecorationImage(
            image: NetworkImage("${bookModel.thumbnail}"),
            //fit: BoxFit.cover,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
