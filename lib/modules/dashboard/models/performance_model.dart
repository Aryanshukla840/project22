class PerformanceModel {
  const PerformanceModel({
    required this.year,
    required this.pending,
    required this.completed,
  });

  final int year;
  final double pending;
  final double completed;

  factory PerformanceModel.fromJson(Map<String, dynamic> json) =>
      PerformanceModel(
        year: json['year'] as int,
        pending: (json['pending'] as num).toDouble(),
        completed: (json['completed'] as num).toDouble(),
      );
}
