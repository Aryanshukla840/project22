import 'package:get/get.dart';

import '../../../data/repositories/dashboard_repository.dart';
import '../controllers/calendar_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/notification_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/project_controller.dart';
import '../controllers/sidebar_controller.dart';
import '../services/dashboard_service.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(DashboardRepository.new, fenix: true);
    Get.lazyPut(
      () => DashboardService(Get.find<DashboardRepository>()),
      fenix: true,
    );
    Get.lazyPut(() => DashboardController(Get.find()), fenix: true);
    Get.lazyPut(() => ProjectController(Get.find()), fenix: true);
    Get.lazyPut(() => NotificationController(Get.find()), fenix: true);
    Get.lazyPut(() => ProfileController(Get.find()), fenix: true);
    Get.lazyPut(CalendarController.new, fenix: true);
    Get.lazyPut(SidebarController.new, fenix: true);
  }
}
