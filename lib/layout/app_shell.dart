import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../config/theme.dart';
import '../providers/providers.dart';

class AppShell extends ConsumerStatefulWidget {
  final Widget child;

  const AppShell({required this.child});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  bool _sidebarExpanded = true;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 1024;
    final user = ref.watch(authProvider).user;

    if (isMobile) {
      return Scaffold(
        body: widget.child,
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Claims'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onTap: (index) {
            switch (index) {
              case 0:
                context.go('/home');
                break;
              case 1:
                context.go('/claims');
                break;
              case 2:
                // Profile
                break;
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.pushNamed('claim-form'),
          child: const Icon(Icons.add),
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          AnimatedContainer(
            duration: AppDurations.normal,
            width: _sidebarExpanded ? 260 : (isTablet ? 64 : 260),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.blue50,
                  AppColors.blue100.withOpacity(0.5),
                ],
              ),
              border: Border(
                right: BorderSide(color: AppColors.borderLight, width: 1.5),
              ),
            ),
            child: Column(
              children: [
                // Logo
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [AppColors.primaryCTA, AppColors.blue600],
                          ),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: AppShadows.blueGlow,
                        ),
                        child: const Center(
                          child: Text(
                            'IC',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      if (_sidebarExpanded) ...[
                        const SizedBox(width: AppSpacing.md),
                        const Text(
                          'InsureClaim',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: AppColors.blue900,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Divider(color: AppColors.borderMedium, height: 1),
                // Navigation Items
                Expanded(
                  child: ListView(
                    children: [
                      _buildNavItem(
                        icon: Icons.home,
                        label: 'Home',
                        onTap: () => context.go('/home'),
                        expanded: _sidebarExpanded,
                      ),
                      _buildNavItem(
                        icon: Icons.description,
                        label: 'Claims',
                        onTap: () => context.go('/claims'),
                        expanded: _sidebarExpanded,
                      ),
                      _buildNavItem(
                        icon: Icons.settings,
                        label: 'Settings',
                        onTap: () {},
                        expanded: _sidebarExpanded,
                      ),
                    ],
                  ),
                ),
                Divider(color: AppColors.borderMedium, height: 1),
                // User Profile
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primaryCTA, AppColors.blue600],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: AppShadows.blueSoft,
                        ),
                        child: Center(
                          child: Text(
                            user?.fullName.substring(0, 1).toUpperCase() ?? 'U',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      if (_sidebarExpanded) ...[
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user?.fullName ?? 'User',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: AppColors.blue900,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                user?.email ?? 'user@example.com',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: AppColors.textSecondary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Bar
                Container(
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackground,
                    border: Border(
                      bottom: BorderSide(color: AppColors.borderLight, width: 1.5),
                    ),
                    boxShadow: AppShadows.blueSoft,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(
                          _sidebarExpanded ? Icons.menu_open : Icons.menu,
                          color: AppColors.blue700,
                        ),
                        onPressed: () => setState(() => _sidebarExpanded = !_sidebarExpanded),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined, color: AppColors.blue700),
                            onPressed: () {},
                          ),
                          const SizedBox(width: AppSpacing.md),
                          IconButton(
                            icon: const Icon(Icons.logout, color: AppColors.blue700),
                            onPressed: () {
                              ref.read(authProvider.notifier).logout();
                              context.go('/login');
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Content
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool expanded,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.button),
          hoverColor: AppColors.blue200.withOpacity(0.3),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primaryCTA, size: 22),
                if (expanded) ...[
                  const SizedBox(width: AppSpacing.md),
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppColors.blue900,
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
