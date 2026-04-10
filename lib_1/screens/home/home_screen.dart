import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../providers/providers.dart';
import '../../widgets/policy_card.dart';
import '../../widgets/custom_loaders.dart';
import '../../widgets/mesh_gradient_background.dart';
import '../../widgets/typewriter_text.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final policiesAsync = ref.watch(policiesProvider);

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: MeshGradientBackground(
        child: Column(
          children: [
            // Enhanced greeting bar with gradient
            _EnhancedGreetingBar(),
            // Main content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section header with animation
                      _SectionHeader(title: 'Your Policies'),
                      const SizedBox(height: AppSpacing.xl),
                      policiesAsync.when(
                        data: (policies) {
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount:
                                  MediaQuery.of(context).size.width > 1024
                                      ? 3
                                      : MediaQuery.of(context).size.width > 600
                                          ? 2
                                          : 1,
                              crossAxisSpacing: AppSpacing.lg,
                              mainAxisSpacing: AppSpacing.lg,
                              childAspectRatio: 1.1,
                            ),
                            itemCount: policies.length,
                            itemBuilder: (context, index) {
                              return _AnimatedPolicyCard(
                                policy: policies[index],
                                index: index,
                              );
                            },
                          );
                        },
                        loading: () => const SizedBox(
                          height: 300,
                          child: Center(child: PremiumLoader()),
                        ),
                        error: (e, s) => Center(
                          child: Text('Error: $e'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                      // Quick stats section
                      _QuickStatsSection(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnhancedGreetingBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.sidebar.withOpacity(0.08),
            AppColors.pageBackground.withOpacity(0.05),
          ],
        ),
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderLight.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Animated greeting
                Row(
                  children: [
                    Text(
                      'Good ${_getGreeting()}, ',
                      style: AppTextStyles.heading2(context).copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    _GreetingEmoji(_getGreeting()),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                // User name with gradient
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [AppColors.sidebar, AppColors.heroDeep],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(
                    user?.fullName ?? 'User',
                    style: AppTextStyles.heading3(context).copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _EnhancedNotificationBell(),
              const SizedBox(width: AppSpacing.lg),
              _EnhancedUserMenu(user: user),
            ],
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 18) return 'Afternoon';
    return 'Evening';
  }
}

class _GreetingEmoji extends StatefulWidget {
  final String greeting;

  const _GreetingEmoji(this.greeting);

  @override
  State<_GreetingEmoji> createState() => _GreetingEmojiState();
}

class _GreetingEmojiState extends State<_GreetingEmoji>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Text(
        widget.greeting == 'Morning'
            ? '🌅'
            : widget.greeting == 'Afternoon'
                ? '☀️'
                : '🌙',
        style: const TextStyle(fontSize: 28),
      ),
    );
  }
}

class _SectionHeader extends StatefulWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  State<_SectionHeader> createState() => _SectionHeaderState();
}

class _SectionHeaderState extends State<_SectionHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Row(
          children: [
            Container(
              width: 4,
              height: 32,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.sidebar, AppColors.heroDeep],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Text(
              widget.title,
              style: AppTextStyles.heading2(context).copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedPolicyCard extends StatefulWidget {
  final dynamic policy;
  final int index;

  const _AnimatedPolicyCard({
    required this.policy,
    required this.index,
  });

  @override
  State<_AnimatedPolicyCard> createState() => _AnimatedPolicyCardState();
}

class _AnimatedPolicyCardState extends State<_AnimatedPolicyCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: PolicyCard(
          policy: widget.policy,
          index: widget.index,
        ),
      ),
    );
  }
}

class _QuickStatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Stats',
          style: AppTextStyles.heading3(context).copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.shield_outlined,
                title: 'Active Policies',
                value: '3',
                color: AppColors.success,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: _StatCard(
                icon: Icons.trending_up_outlined,
                title: 'Total Coverage',
                value: '\$50K',
                color: AppColors.sidebar,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: _StatCard(
                icon: Icons.calendar_today_outlined,
                title: 'Claims Filed',
                value: '2',
                color: AppColors.warning,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              widget.color.withOpacity(0.1),
              widget.color.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
            color: _isHovered
                ? widget.color.withOpacity(0.5)
                : widget.color.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: widget.color.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                widget.icon,
                color: widget.color,
                size: 20,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              widget.title,
              style: AppTextStyles.bodySmall(context).copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              widget.value,
              style: AppTextStyles.heading3(context).copyWith(
                color: widget.color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnhancedNotificationBell extends StatefulWidget {
  @override
  State<_EnhancedNotificationBell> createState() =>
      _EnhancedNotificationBellState();
}

class _EnhancedNotificationBellState extends State<_EnhancedNotificationBell>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: _isHovered
              ? AppColors.sidebar.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Stack(
          children: [
            Icon(
              Icons.notifications_outlined,
              color: AppColors.sidebar,
              size: 24,
            ),
            Positioned(
              right: 0,
              top: 0,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1.0)
                    .animate(_controller),
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.errorText,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.errorText.withOpacity(0.5),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnhancedUserMenu extends ConsumerStatefulWidget {
  final dynamic user;

  const _EnhancedUserMenu({required this.user});

  @override
  ConsumerState<_EnhancedUserMenu> createState() => _EnhancedUserMenuState();
}

class _EnhancedUserMenuState extends ConsumerState<_EnhancedUserMenu> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: PopupMenuButton<String>(
        onSelected: (value) {
          if (value == 'logout') {
            ref.read(authProvider.notifier).logout();
            context.go('/login');
          }
        },
        itemBuilder: (context) => <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: 'profile',
            child: Row(
              children: [
                Icon(Icons.person_outline, color: AppColors.sidebar),
                const SizedBox(width: AppSpacing.md),
                const Text('Profile'),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: 'settings',
            child: Row(
              children: [
                Icon(Icons.settings_outlined, color: AppColors.sidebar),
                const SizedBox(width: AppSpacing.md),
                const Text('Settings'),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem<String>(
            value: 'logout',
            child: Row(
              children: [
                Icon(Icons.logout, color: AppColors.errorText),
                const SizedBox(width: AppSpacing.md),
                Text(
                  'Logout',
                  style: TextStyle(color: AppColors.errorText),
                ),
              ],
            ),
          ),
        ],
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.sidebar.withOpacity(_isHovered ? 0.15 : 0.08),
                AppColors.pageBackground.withOpacity(_isHovered ? 0.1 : 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(AppRadius.button),
            border: Border.all(
              color: _isHovered
                  ? AppColors.sidebar.withOpacity(0.5)
                  : AppColors.borderLight,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.sidebar, AppColors.heroDeep],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    if (_isHovered)
                      BoxShadow(
                        color: AppColors.sidebar.withOpacity(0.3),
                        blurRadius: 8,
                      ),
                  ],
                ),
                child: Center(
                  child: Text(
                    widget.user?.fullName.substring(0, 1).toUpperCase() ?? 'U',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.expand_more,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
