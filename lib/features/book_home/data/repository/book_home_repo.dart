import 'package:dartz/dartz.dart';
import 'package:google_books/core/errors/failure.dart';
import 'package:google_books/features/book_home/data/model/book_model.dart';

abstract class BookHomeRepo {
  Future<Either<Failure, List<BookModel>>> getProgrammingBooks();
  Future<Either<Failure, BookModel>> getBookDetails({required String id});
  Future<Either<Failure, List<BookModel>>> getSimilarBooks({required String subject});
  Future<Either<Failure, List<BookModel>>>  fetchNewestBooks();
}