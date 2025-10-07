import 'package:equatable/equatable.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';

abstract class ProgrammingBooksStates extends Equatable {
  const ProgrammingBooksStates();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ProgrammingBooksInitial extends ProgrammingBooksStates {}

class ProgrammingBooksLoadingState extends ProgrammingBooksStates {}

class ProgrammingBooksSuccessState extends ProgrammingBooksStates {
  final List<BookModel> books;
  const ProgrammingBooksSuccessState(this.books);
}

class ProgrammingBooksFailureState extends ProgrammingBooksStates {
  final String error;
  const ProgrammingBooksFailureState(this.error);
}
