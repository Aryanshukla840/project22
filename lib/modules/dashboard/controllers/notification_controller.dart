import 'package:get/get.dart';

import '../models/notification_model.dart';
import '../services/dashboard_service.dart';

class NotificationController extends GetxController {
  NotificationController(this._service);

  final DashboardService _service;
  final notifications = <NotificationModel>[].obs;

  int get unreadCount =>
      notifications.where((notification) => !notification.isRead).length;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    notifications.assignAll(await _service.getNotifications());
  }
}
