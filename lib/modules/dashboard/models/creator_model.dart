class CreatorModel {
  const CreatorModel({
    required this.username,
    required this.avatarUrl,
    required this.artworks,
    required this.rating,
  });

  final String username;
  final String avatarUrl;
  final int artworks;
  final double rating;

  factory CreatorModel.fromJson(Map<String, dynamic> json) => CreatorModel(
    username: json['username'] as String,
    avatarUrl: json['avatarUrl'] as String,
    artworks: json['artworks'] as int,
    rating: (json['rating'] as num).toDouble(),
  );
}
