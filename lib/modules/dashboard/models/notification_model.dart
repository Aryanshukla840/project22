class NotificationModel {
  const NotificationModel({
    required this.title,
    required this.message,
    required this.isRead,
  });

  final String title;
  final String message;
  final bool isRead;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        title: json['title'] as String,
        message: json['message'] as String,
        isRead: json['isRead'] as bool? ?? false,
      );
}
