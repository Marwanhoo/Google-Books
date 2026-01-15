import 'package:equatable/equatable.dart';

class BookModel extends Equatable {
  final String id;
  final String? title;
  final String? subtitle;
  final List<String>? authors;
  final String? publishedDate;
  final int? pageCount;
  final String? thumbnail;
  final String? language;
  final String? previewLink;
  final String? infoLink;
  final String? description;
  final List<String>? categories;

  const BookModel({
    required this.id,
    this.title,
    this.subtitle,
    this.authors,
    this.publishedDate,
    this.pageCount,
    this.thumbnail,
    this.language,
    this.previewLink,
    this.infoLink,
    this.description,
    this.categories,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['volumeInfo']['title'],
      subtitle: json['volumeInfo']['subtitle'],
      //authors: json['volumeInfo']['authors'],
      authors: (json['volumeInfo']['authors'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      publishedDate: json['volumeInfo']['publishedDate'],
      pageCount: json['volumeInfo']['pageCount'],
      thumbnail: json['volumeInfo']['imageLinks']?['thumbnail'],
      language: json['volumeInfo']['language'],
      previewLink: json['volumeInfo']['previewLink'],
      infoLink: json['volumeInfo']['infoLink'],
      description: json['volumeInfo']['description'],
      categories: (json['volumeInfo']?['categories'] as List?)
          ?.map((e) => e.toString())
          .toList() ?? [],
    );
  }

  BookModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    List<String>? authors,
    String? publishedDate,
    int? pageCount,
    String? thumbnail,
    String? language,
    String? previewLink,
    String? infoLink,
    String? description,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      authors: authors ?? this.authors,
      publishedDate: publishedDate ?? this.publishedDate,
      pageCount: pageCount ?? this.pageCount,
      thumbnail: thumbnail ?? this.thumbnail,
      language: language ?? this.language,
      previewLink: previewLink ?? this.previewLink,
      infoLink: infoLink ?? this.infoLink,
      description: description ?? this.description,
    );
  }

  // BookModel.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   kind = json['kind'];
  //   selfLink = json['selfLink'];
  // }

  @override
  // TODO: implement props
  List<Object?> get props => [
    id,
    title,
    subtitle,
    authors,
    publishedDate,
    pageCount,
    thumbnail,
    language,
    previewLink,
    infoLink,
    description,
  ];
}
