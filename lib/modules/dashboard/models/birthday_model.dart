class BirthdayModel {
  const BirthdayModel({
    required this.name,
    required this.avatarUrl,
    required this.date,
  });

  final String name;
  final String avatarUrl;
  final DateTime date;

  factory BirthdayModel.fromJson(Map<String, dynamic> json) => BirthdayModel(
    name: json['name'] as String,
    avatarUrl: json['avatarUrl'] as String,
    date: DateTime.parse(json['date'] as String),
  );
}
