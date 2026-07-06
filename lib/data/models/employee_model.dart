class EmployeeModel {
  const EmployeeModel({
    required this.name,
    required this.role,
    required this.avatarUrl,
  });

  final String name;
  final String role;
  final String avatarUrl;

  factory EmployeeModel.fromJson(Map<String, dynamic> json) => EmployeeModel(
    name: json['name'] as String,
    role: json['role'] as String,
    avatarUrl: json['avatarUrl'] as String,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'role': role,
    'avatarUrl': avatarUrl,
  };
}
