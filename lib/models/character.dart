class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String image;
  final String origin;
  final String location;
  final int episodeCount;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
    required this.origin,
    required this.location,
    required this.episodeCount,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? 'Unknown',
      status: json['status'] ?? 'unknown',
      species: json['species'] ?? 'unknown',
      gender: json['gender'] ?? 'unknown',
      image: json['image'] ?? '',
      origin: json['origin'] is Map ? json['origin']['name'] ?? 'Unknown' : json['origin'] ?? 'Unknown',
      location: json['location'] is Map ? json['location']['name'] ?? 'Unknown' : json['location'] ?? 'Unknown',
      episodeCount: json['episodeCount'] is int
          ? json['episodeCount']
          : int.tryParse(json['episodeCount'].toString()) ?? 0,
    );
  }

}
