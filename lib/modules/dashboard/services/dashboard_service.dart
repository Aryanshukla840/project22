import '../../../data/models/employee_model.dart';
import '../../../data/repositories/dashboard_repository.dart';
import '../models/birthday_model.dart';
import '../models/creator_model.dart';
import '../models/notification_model.dart';
import '../models/performance_model.dart';
import '../models/project_model.dart';

class DashboardService {
  DashboardService(this._repository);

  final DashboardRepository _repository;

  Future<EmployeeModel> getProfile() => _repository.getProfile();
  Future<List<ProjectModel>> getProjects() => _repository.getProjects();
  Future<List<CreatorModel>> getCreators() => _repository.getCreators();
  Future<List<PerformanceModel>> getPerformance() =>
      _repository.getPerformance();
  Future<List<BirthdayModel>> getBirthdays() => _repository.getBirthdays();
  Future<List<BirthdayModel>> getAnniversaries() =>
      _repository.getAnniversaries();
  Future<List<NotificationModel>> getNotifications() =>
      _repository.getNotifications();
}
