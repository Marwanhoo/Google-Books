import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';
import 'package:google_books/features/book_home/view/programming/programming_books_list_view_item.dart';
import 'package:google_books/features/book_home/viewmodel/programming_books/programming_books_cubit.dart';
import 'package:google_books/features/book_home/viewmodel/programming_books/programming_books_state.dart';
import 'package:google_books/features/books_details/view/book_details_screen.dart';

class ProgrammingBooksListView extends StatefulWidget {
  const ProgrammingBooksListView({super.key});

  @override
  State<ProgrammingBooksListView> createState() =>
      _ProgrammingBooksListViewState();
}

class _ProgrammingBooksListViewState extends State<ProgrammingBooksListView> {
  @override
  void initState() {
    BlocProvider.of<ProgrammingBooksCubit>(context).getProgrammingBooks();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProgrammingBooksCubit, ProgrammingBooksStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if (state is ProgrammingBooksLoadingState) {
          return CircularProgressIndicator();
        } else if (state is ProgrammingBooksFailureState) {
          return Text(state.error);
        } else if (state is ProgrammingBooksSuccessState) {
          List<BookModel> books = state.books;
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                BookModel book = books[index];
                return InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => BookDetailsScreen(id: book.id),
                      ),
                    );
                  },
                  child: ProgrammingBooksListViewItem(bookModel: book),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              itemCount: books.length,
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }
}
