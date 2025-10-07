import 'package:equatable/equatable.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';

abstract class SimilarBooksStates extends Equatable {
  const SimilarBooksStates();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SimilarBooksInitial extends SimilarBooksStates {}

class SimilarBooksLoadingState extends SimilarBooksStates {}

class SimilarBooksSuccessState extends SimilarBooksStates {
  final List<BookModel> books;
  const SimilarBooksSuccessState(this.books);
}

class SimilarBooksFailureState extends SimilarBooksStates {
  final String error;
  const SimilarBooksFailureState(this.error);
}
