class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.isFeatured,
  });

  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final bool isFeatured;

  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
    id: json['id'] as int,
    name: json['name'] as String,
    description: json['description'] as String,
    imageUrl: json['imageUrl'] as String,
    isFeatured: json['isFeatured'] as bool? ?? false,
  );
}
