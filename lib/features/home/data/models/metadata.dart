class Metadata {
  int currentPage;
  int numberOfPages;
  int limit;

  Metadata(
      {required this.currentPage,
      required this.numberOfPages,
      required this.limit});

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        currentPage: json['currentPage'] as int,
        numberOfPages: json['numberOfPages'] as int,
        limit: json['limit'] as int,
      );
}
