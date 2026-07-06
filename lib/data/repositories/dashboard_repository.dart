import '../../core/utils/image_urls.dart';
import '../../modules/dashboard/models/birthday_model.dart';
import '../../modules/dashboard/models/creator_model.dart';
import '../../modules/dashboard/models/notification_model.dart';
import '../../modules/dashboard/models/performance_model.dart';
import '../../modules/dashboard/models/project_model.dart';
import '../models/employee_model.dart';

class DashboardRepository {
  Future<EmployeeModel> getProfile() async => EmployeeModel.fromJson({
    'name': 'Pooja Mishra',
    'role': 'Admin',
    'avatarUrl': ImageUrls.profile,
  });

  Future<List<ProjectModel>> getProjects() async => _projects
      .map((json) => ProjectModel.fromJson(json))
      .toList(growable: false);

  Future<List<CreatorModel>> getCreators() async => _creators
      .map((json) => CreatorModel.fromJson(json))
      .toList(growable: false);

  Future<List<PerformanceModel>> getPerformance() async => _performance
      .map((json) => PerformanceModel.fromJson(json))
      .toList(growable: false);

  Future<List<BirthdayModel>> getBirthdays() async => _birthdays
      .map((json) => BirthdayModel.fromJson(json))
      .toList(growable: false);

  Future<List<BirthdayModel>> getAnniversaries() async => _anniversaries
      .map((json) => BirthdayModel.fromJson(json))
      .toList(growable: false);

  Future<List<NotificationModel>> getNotifications() async => _notifications
      .map((json) => NotificationModel.fromJson(json))
      .toList(growable: false);
}

final _projects = [
  {
    'id': 1,
    'name': 'Technology behind the Blockchain',
    'description': 'Project #1 - See project details',
    'imageUrl': ImageUrls.projectOne,
    'isFeatured': true,
  },
  {
    'id': 2,
    'name': 'Digital workplace analytics',
    'description': 'Project #2 - See project details',
    'imageUrl': ImageUrls.projectTwo,
    'isFeatured': false,
  },
  {
    'id': 3,
    'name': 'Finance reporting suite',
    'description': 'Project #3 - See project details',
    'imageUrl': ImageUrls.projectThree,
    'isFeatured': false,
  },
  {
    'id': 4,
    'name': 'Employee experience hub',
    'description': 'Project #4 - See project details',
    'imageUrl': ImageUrls.projectTwo,
    'isFeatured': false,
  },
];

final _creators = [
  {
    'username': '@maddison_c21',
    'avatarUrl': ImageUrls.avatarTwo,
    'artworks': 9821,
    'rating': 0.86,
  },
  {
    'username': '@karl.will02',
    'avatarUrl': ImageUrls.avatarOne,
    'artworks': 7032,
    'rating': 0.74,
  },
  {
    'username': '@angela.design',
    'avatarUrl': ImageUrls.profile,
    'artworks': 9127,
    'rating': 0.81,
  },
  {
    'username': '@maddison_c21',
    'avatarUrl': ImageUrls.avatarThree,
    'artworks': 9821,
    'rating': 0.79,
  },
];

final _performance = [
  {'year': 2015, 'pending': 32, 'completed': 23},
  {'year': 2016, 'pending': 18, 'completed': 17},
  {'year': 2017, 'pending': 13, 'completed': 34},
  {'year': 2018, 'pending': 42, 'completed': 39},
  {'year': 2019, 'pending': 12, 'completed': 14},
  {'year': 2020, 'pending': 48, 'completed': 36},
];

final _birthdays = [
  {'name': 'Aaron', 'avatarUrl': ImageUrls.avatarOne, 'date': '2026-06-28'},
  {'name': 'Pooja', 'avatarUrl': ImageUrls.avatarThree, 'date': '2026-06-28'},
];

final _anniversaries = [
  {'name': 'Mia', 'avatarUrl': ImageUrls.avatarTwo, 'date': '2026-06-28'},
  {'name': 'Jordan', 'avatarUrl': ImageUrls.avatarOne, 'date': '2026-06-28'},
  {'name': 'Noah', 'avatarUrl': ImageUrls.avatarThree, 'date': '2026-06-28'},
];

final _notifications = [
  {
    'title': 'Review ready',
    'message': 'Finance reporting suite needs approval.',
    'isRead': false,
  },
  {
    'title': 'Birthday reminder',
    'message': 'Two teammates have birthdays today.',
    'isRead': false,
  },
  {
    'title': 'Workspace synced',
    'message': 'Adstacks files were updated.',
    'isRead': true,
  },
];
