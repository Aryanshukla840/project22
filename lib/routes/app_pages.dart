import 'package:get/get.dart';

import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';

class AppRoutes {
  const AppRoutes._();

  static const dashboard = '/dashboard';
}

class AppPages {
  const AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
  ];
}
