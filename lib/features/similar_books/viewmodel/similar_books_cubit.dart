import 'package:bloc/bloc.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo.dart';
import 'package:google_books/features/books_details/viewmodel/book_details_state.dart';
import 'package:google_books/features/similar_books/viewmodel/similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksStates> {
  SimilarBooksCubit(this.homeRepo) : super(SimilarBooksInitial());
  final BookHomeRepo homeRepo;

  Future<void> getSimilarBooks({required String subject}) async {
    emit(SimilarBooksLoadingState());
    final result = await homeRepo.getSimilarBooks(subject: subject);
    result.fold(
      (failure) => emit(SimilarBooksFailureState(failure.message)),
      (books) => emit(SimilarBooksSuccessState(books)),
    );
  }
}
