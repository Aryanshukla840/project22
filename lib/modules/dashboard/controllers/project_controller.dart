import 'package:get/get.dart';

import '../models/project_model.dart';
import '../services/dashboard_service.dart';

class ProjectController extends GetxController {
  ProjectController(this._service);

  final DashboardService _service;
  final projects = <ProjectModel>[].obs;
  final searchQuery = ''.obs;

  List<ProjectModel> get filteredProjects {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return projects;
    return projects
        .where((project) => project.name.toLowerCase().contains(query))
        .toList(growable: false);
  }

  @override
  void onInit() {
    super.onInit();
    loadProjects();
  }

  Future<void> loadProjects() async {
    projects.assignAll(await _service.getProjects());
  }

  void updateSearch(String value) => searchQuery.value = value;
}
