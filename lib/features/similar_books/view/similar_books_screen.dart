import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';
import 'package:google_books/features/book_home/view/programming/programming_books_list_view_item.dart';
import 'package:google_books/features/similar_books/viewmodel/similar_books_cubit.dart';
import 'package:google_books/features/similar_books/viewmodel/similar_books_state.dart';

class SimilarBooksListView extends StatelessWidget {
  const SimilarBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SimilarBooksCubit, SimilarBooksStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if (state is SimilarBooksLoadingState) {
          return CircularProgressIndicator();
        } else if (state is SimilarBooksFailureState) {
          return Text(state.error);
        } else if (state is SimilarBooksSuccessState) {
          List<BookModel> books = state.books;
          return Expanded(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  BookModel book = books[index];
                  return ProgrammingBooksListViewItem(bookModel: book);
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: 10);
                },
                itemCount: books.length,
              ),
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }
}
