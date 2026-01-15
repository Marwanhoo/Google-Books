import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_books/core/utils/service_locator.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo.dart';
import 'package:google_books/features/book_home/data/repository/book_home_repo_impl.dart';
import 'package:google_books/features/book_home/view/book_home_screen.dart';
import 'package:google_books/features/book_home/viewmodel/newest_books/newest_books_cubit.dart';
import 'package:google_books/features/book_home/viewmodel/programming_books/programming_books_cubit.dart';
import 'package:google_books/features/books_details/viewmodel/book_details_cubit.dart';
import 'package:google_books/features/similar_books/viewmodel/similar_books_cubit.dart';

import 'core/utils/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(create: (context) => getIt.get<FeaturedBooksCubit>()),
        // BlocProvider(create: (context) => getIt.get<NewestBooksCubit>()),
        BlocProvider(create: (context) => ProgrammingBooksCubit(getIt.get<BookHomeRepo>())),
        BlocProvider(create: (context) => NewestBooksCubit(getIt.get<BookHomeRepo>())),
        BlocProvider(create: (context) => BookDetailsCubit(getIt.get<BookHomeRepo>())),
        BlocProvider(create: (context) => SimilarBooksCubit(getIt.get<BookHomeRepo>())),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.dark,
        home: BookHomeScreen(),
      ),
    );
  }
}


//----