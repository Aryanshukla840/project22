import 'package:get/get.dart';

import '../../../data/models/employee_model.dart';
import '../models/birthday_model.dart';
import '../services/dashboard_service.dart';

class ProfileController extends GetxController {
  ProfileController(this._service);

  final DashboardService _service;
  final Rxn<EmployeeModel> employee = Rxn<EmployeeModel>();
  final birthdays = <BirthdayModel>[].obs;
  final anniversaries = <BirthdayModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final results = await Future.wait([
      _service.getProfile(),
      _service.getBirthdays(),
      _service.getAnniversaries(),
    ]);
    employee.value = results[0] as EmployeeModel;
    birthdays.assignAll(results[1] as List<BirthdayModel>);
    anniversaries.assignAll(results[2] as List<BirthdayModel>);
  }
}
