import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_typography.dart';
import '../../../shared/widgets/sidebar_navigation.dart';
import '../../auth/providers/auth_provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  bool _isSidebarOpen = true;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 768;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content Area
            Positioned.fill(
              child: Row(
                children: [
                  // Desktop: Sidebar takes space
                  if (isDesktop)
                    SidebarNavigation(
                      currentRoute: '/home',
                      onNavigate: (route) {
                        GoRouter.of(context).go(route);
                      },
                      isOpen: _isSidebarOpen,
                      onToggle: () {
                        setState(() {
                          _isSidebarOpen = !_isSidebarOpen;
                        });
                      },
                    ),
                  
                  // Main Content - FIXED: Uses Expanded to fill remaining space
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Mobile Menu Button
                            if (!isDesktop)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: IconButton(
                                  icon: const Icon(Icons.menu, color: AppColors.primaryGreen),
                                  onPressed: () {
                                    setState(() {
                                      _isSidebarOpen = !_isSidebarOpen;
                                    });
                                  },
                                ),
                              ),
                            
                            // Header Section
                            Consumer<AuthProvider>(
                              builder: (context, authProvider, _) {
                                final user = authProvider.currentUser;
                                
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome, ${user?.name ?? "User"}!',
                                      style: AppTypography.displayMedium,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Dashboard Overview',
                                      style: AppTypography.bodyMedium.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Stats Cards Row
                            Wrap(
                              spacing: 16,
                              runSpacing: 16,
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: _StatsCard(
                                    title: 'Successful',
                                    value: '12',
                                    color: AppColors.successGreen,
                                  ),
                                ),
                                SizedBox(
                                  width: 100,
                                  child: _StatsCard(
                                    title: 'Failed',
                                    value: '3',
                                    color: AppColors.errorRed,
                                  ),
                                ),
                                SizedBox(
                                  width: 100,
                                  child: _StatsCard(
                                    title: 'Expired',
                                    value: '5',
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Airtime Info Row
                            Column(
                              children: [
                                _InfoCard(
                                  title: 'Airtime Used Today',
                                  value: 'Ksh 0.00',
                                  icon: Icons.visibility_outlined,
                                ),
                                const SizedBox(height: 16),
                                _InfoCard(
                                  title: 'Airtime Balance',
                                  value: 'Ksh ****',
                                  icon: Icons.visibility_outlined,
                                  isHidden: true,
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Weekly Commission Section
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                              decoration: BoxDecoration(
                                color: AppColors.darkSurface,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                                border: Border.all(color: AppColors.borderColor),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Weekly Commission: Ksh 2,450',
                                    style: AppTypography.headlineSmall.copyWith(
                                      color: AppColors.primaryGreen,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: AppColors.darkBackground,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Chart Visualization\n(Will show with real data)',
                                        textAlign: TextAlign.center,
                                        style: AppTypography.bodyMedium.copyWith(
                                          color: AppColors.textTertiary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Quick Actions
                            Text(
                              'Quick Actions',
                              style: AppTypography.headlineSmall,
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 16,
                              runSpacing: 16,
                              children: [
                                _QuickActionButton(
                                  icon: Icons.add,
                                  label: 'New Transaction',
                                  onTap: () {},
                                ),
                                _QuickActionButton(
                                  icon: Icons.bar_chart,
                                  label: 'View Analytics',
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Mobile: Overlay Sidebar with Barrier
            if (!isDesktop)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                left: _isSidebarOpen ? 0 : -(AppDimensions.sidebarWidthExpanded),
                top: 0,
                bottom: 0,
                width: AppDimensions.sidebarWidthExpanded,
                child: SidebarNavigation(
                  currentRoute: '/home',
                  onNavigate: (route) {
                    GoRouter.of(context).go(route);
                  },
                  isOpen: true,
                  onToggle: () {
                    setState(() {
                      _isSidebarOpen = !_isSidebarOpen;
                    });
                  },
                ),
              ),
            
            // Scrim/Barrier for mobile
            if (!isDesktop && _isSidebarOpen)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isSidebarOpen = false;
                    });
                  },
                  child: AnimatedOpacity(
                    opacity: _isSidebarOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      color: Colors.black.withOpacity(0.3),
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


class _StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  
  const _StatsCard({
    required this.title,
    required this.value,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}


class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isHidden;
  
  const _InfoCard({
    required this.title,
    required this.value,
    required this.icon,
    this.isHidden = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: AppTypography.bodyLarge,
              ),
              Icon(icon, color: AppColors.textSecondary, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}


class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryGreen, size: 32),
            const SizedBox(height: 12),
            Text(
              label,
              style: AppTypography.labelMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
