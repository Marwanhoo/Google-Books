import 'package:bloc/bloc.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo.dart';
import 'package:google_books/features/books_details/viewmodel/book_details_state.dart';

class BookDetailsCubit extends Cubit<BookDetailsStates> {
  BookDetailsCubit(this.homeRepo) : super(BookDetailsInitial());
  final BookHomeRepo homeRepo;

  Future<void> getBookDetails({required String id}) async {
    emit(BookDetailsLoadingState());
    final result = await homeRepo.getBookDetails(id: id);
    result.fold(
      (failure) => emit(BookDetailsFailureState(failure.message)),
      (books) {
        emit(BookDetailsSuccessState(books));
      },
    );
  }
}
