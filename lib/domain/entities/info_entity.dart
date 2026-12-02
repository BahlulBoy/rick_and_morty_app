class InfoEntity {
  final int? count;
  final int? pages;
  final String? next;
  final String? prev;

  const InfoEntity({
    this.count,
    this.pages,
    this.next,
    this.prev,
  });

  factory fromJson(Map json) => InfoEntity(
    count: json['count'],
    pages: json['pages'],
    next: json['next'],
    prev: json['prev'],
  );
}