import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_typography.dart';
import '../../../shared/widgets/sidebar_navigation.dart';
import '../providers/bundle_offers_provider.dart';


class OffersScreen extends StatefulWidget {
  const OffersScreen({Key? key}) : super(key: key);
  
  @override
  State<OffersScreen> createState() => _OffersScreenState();
}


class _OffersScreenState extends State<OffersScreen> {
  bool _isSidebarOpen = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BundleOffersProvider>().fetchBundleOffers();
    });
  }
  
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
                      currentRoute: '/offers',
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
                  
                  // Main Content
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

                            // Title
                            Text(
                              'My Offers',
                              style: AppTypography.displayMedium,
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Filter Buttons - FIXED: Use Wrap for overflow
                            Consumer<BundleOffersProvider>(
                              builder: (context, provider, _) {
                                const filters = ['All', 'Data', 'Minutes', 'SMS'];
                                
                                return Wrap(
                                  spacing: 12,
                                  runSpacing: 12,
                                  children: filters
                                      .map((filter) => GestureDetector(
                                            onTap: () => provider.filterOffers(filter),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: provider.selectedFilter == filter
                                                    ? AppColors.primaryGreen
                                                    : Colors.transparent,
                                                borderRadius: BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: AppColors.borderColor,
                                                ),
                                              ),
                                              child: Text(
                                                filter,
                                                style: AppTypography.labelMedium.copyWith(
                                                  color: provider.selectedFilter == filter
                                                      ? AppColors.textPrimary
                                                      : AppColors.textSecondary,
                                                ),
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                );
                              },
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Offers List
                            Consumer<BundleOffersProvider>(
                              builder: (context, provider, _) {
                                if (provider.isLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryGreen,
                                    ),
                                  );
                                }
                                
                                if (provider.filteredOffers.isEmpty) {
                                  return const Center(
                                    child: Text(
                                      'No offers available',
                                      style: AppTypography.bodyMedium,
                                    ),
                                  );
                                }
                                
                                return Column(
                                  children: provider.filteredOffers.map((offer) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 12),
                                      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                                      decoration: BoxDecoration(
                                        color: AppColors.darkSurface,
                                        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                                        border: Border.all(color: AppColors.borderColor),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  offer.displayName,
                                                  style: AppTypography.headlineSmall.copyWith(
                                                    color: AppColors.primaryGreen,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    Text(
                                                      'Ksh ${offer.priceKsh}',
                                                      style: AppTypography.bodyMedium,
                                                    ),
                                                    const SizedBox(width: 16),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 4,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors.primaryGreen.withOpacity(0.2),
                                                        borderRadius: BorderRadius.circular(4),
                                                      ),
                                                      child: Text(
                                                        'Commission: ${offer.commissionRate}%',
                                                        style: AppTypography.labelMedium.copyWith(
                                                          color: AppColors.primaryGreen,
                                                          fontSize: 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  'Code: ${offer.activationCode}',
                                                  style: AppTypography.bodySmall.copyWith(
                                                    color: AppColors.textSecondary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          
                                          // Switch
                                          Switch(
                                            value: true,
                                            onChanged: (value) {},
                                            activeColor: AppColors.primaryGreen,
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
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
                  currentRoute: '/offers',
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
