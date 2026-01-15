import 'package:bloc/bloc.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo.dart';
import 'package:google_books/features/book_home/viewmodel/programming_books/programming_books_state.dart';

class ProgrammingBooksCubit extends Cubit<ProgrammingBooksStates> {
  ProgrammingBooksCubit(this.homeRepo) : super(ProgrammingBooksInitial());

  final BookHomeRepo homeRepo;

  Future<void> getProgrammingBooks() async {
    emit(ProgrammingBooksLoadingState());
    final result = await homeRepo.getProgrammingBooks();
    result.fold(
      (failure) {
        print("=================");
        print(failure);
        emit(ProgrammingBooksFailureState(failure.message));
      },
      (books) => emit(ProgrammingBooksSuccessState(books)),
    );
  }
}
