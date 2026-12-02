class LocationEntity {
  final String? name;
  final String? url;

  const LocationEntity({
    this.name,
    this.url,
  });

  factory fromJson(Map json) => LocationEntity(
    name: json['name'],
    url: json['url'],
  );
}