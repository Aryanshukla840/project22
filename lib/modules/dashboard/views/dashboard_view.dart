import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/project_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/creator_tile.dart';
import '../widgets/dashboard_banner.dart';
import '../widgets/performance_chart.dart';
import '../widgets/project_card.dart';
import '../widgets/right_panel.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.keyD, control: true):
            _ToggleThemeIntent(),
      },
      child: Actions(
        actions: {
          _ToggleThemeIntent: CallbackAction<_ToggleThemeIntent>(
            onInvoke: (_) {
              Get.find<ThemeController>().toggleTheme();
              return null;
            },
          ),
        },
        child: Focus(
          autofocus: true,
          child: ResponsiveLayout(
            mobile: const _MobileDashboard(),
            tablet: const _TabletDashboard(),
            desktop: const _DesktopDashboard(),
          ),
        ),
      ),
    );
  }
}

class _DesktopDashboard extends StatelessWidget {
  const _DesktopDashboard();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: _DashboardScroll(
              padding: const EdgeInsets.all(AppConstants.spacing),
              child: _MainContent(onMenuPressed: () {}),
            ),
          ),
          const SizedBox(
            width: AppConstants.rightPanelWidth,
            child: SingleChildScrollView(primary: false, child: RightPanel()),
          ),
        ],
      ),
    );
  }
}

class _TabletDashboard extends StatelessWidget {
  const _TabletDashboard();

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      drawer: const Drawer(
        width: AppConstants.sidebarWidth,
        child: Sidebar(forceExpanded: true),
      ),
      body: _DashboardScroll(
        padding: const EdgeInsets.all(AppConstants.spacing),
        child: Column(
          children: [
            _MainContent(
              onMenuPressed: () => scaffoldKey.currentState?.openDrawer(),
            ),
            const SizedBox(height: AppConstants.spacing),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const RightPanel(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileDashboard extends StatelessWidget {
  const _MobileDashboard();

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      drawer: const Drawer(
        width: AppConstants.sidebarWidth,
        child: Sidebar(forceExpanded: true),
      ),
      body: SafeArea(
        bottom: false,
        child: _DashboardScroll(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _MainContent(
                onMenuPressed: () => scaffoldKey.currentState?.openDrawer(),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: const RightPanel(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardScroll extends StatefulWidget {
  const _DashboardScroll({required this.child, required this.padding});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  State<_DashboardScroll> createState() => _DashboardScrollState();
}

class _DashboardScrollState extends State<_DashboardScroll> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      thumbVisibility: ResponsiveLayout.isDesktop(context),
      child: SingleChildScrollView(
        controller: _controller,
        primary: false,
        padding: widget.padding,
        child: widget.child,
      ),
    );
  }
}

class _MainContent extends StatelessWidget {
  const _MainContent({required this.onMenuPressed});

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    final dashboard = Get.find<DashboardController>();
    final projects = Get.find<ProjectController>();

    return Obx(
      () => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: dashboard.isLoading.value
            ? const _LoadingSkeleton()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TopBar(onMenuPressed: onMenuPressed),
                  const SizedBox(height: AppConstants.spacing),
                  const DashboardBanner(),
                  const SizedBox(height: AppConstants.spacing),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final stacked = constraints.maxWidth < 760;
                      final projectCard = Obx(
                        () => ProjectsCard(projects: projects.filteredProjects),
                      );
                      final creatorsCard = TopCreatorsCard(
                        creators: dashboard.creators,
                      );
                      if (stacked) {
                        return Column(
                          children: [
                            projectCard,
                            const SizedBox(height: AppConstants.spacing),
                            SizedBox(height: 360, child: creatorsCard),
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: projectCard),
                          const SizedBox(width: AppConstants.spacing),
                          Expanded(
                            child: SizedBox(height: 344, child: creatorsCard),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppConstants.spacing),
                  PerformanceChart(items: dashboard.performance),
                ],
              ),
      ),
    );
  }
}

class _LoadingSkeleton extends StatelessWidget {
  const _LoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (index) => Container(
          height: index == 1 ? 220 : 80,
          margin: const EdgeInsets.only(bottom: AppConstants.spacing),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}

class _ToggleThemeIntent extends Intent {
  const _ToggleThemeIntent();
}
