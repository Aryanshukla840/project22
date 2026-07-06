import 'package:get/get.dart';

import '../models/creator_model.dart';
import '../models/performance_model.dart';
import '../services/dashboard_service.dart';

class DashboardController extends GetxController {
  DashboardController(this._service);

  final DashboardService _service;
  final creators = <CreatorModel>[].obs;
  final performance = <PerformanceModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    isLoading.value = true;
    final results = await Future.wait([
      _service.getCreators(),
      _service.getPerformance(),
    ]);
    creators.assignAll(results[0] as List<CreatorModel>);
    performance.assignAll(results[1] as List<PerformanceModel>);
    isLoading.value = false;
  }
}
