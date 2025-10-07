import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:google_books/core/utils/api_services.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo_impl.dart';
import 'package:google_books/features/book_home/viewmodel/newest_books/newest_books_cubit.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<Dio>(Dio());
  getIt.registerSingleton<ApiServices>(ApiServices(getIt.get<Dio>()));
  getIt.registerSingleton<BookHomeRepo>(
    BookHomeRepoImpl(getIt.get<ApiServices>()),
  );
  //getIt.registerSingleton<FeaturedBooksCubit>(FeaturedBooksCubit(getIt.get<BookHomeRepo>()));
  //getIt.registerSingleton<NewestBooksCubit>(NewestBooksCubit(getIt.get<BookHomeRepo>()));
}
