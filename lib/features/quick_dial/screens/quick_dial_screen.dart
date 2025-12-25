import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_typography.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/sidebar_navigation.dart';


class QuickDialScreen extends StatefulWidget {
  const QuickDialScreen({Key? key}) : super(key: key);

  @override
  State<QuickDialScreen> createState() => _QuickDialScreenState();
}


class _QuickDialScreenState extends State<QuickDialScreen> {
  bool _isSidebarOpen = true;
  final TextEditingController _phoneController = TextEditingController();
  
  final List<Map<String, String>> _quickBundles = [
    {'name': '1.5 GB - 3 Hrs', 'price': 'Ksh 50'},
    {'name': '350 MBS - 7 Days', 'price': 'Ksh 49'},
    {'name': '2.5GB - 7 Days', 'price': 'Ksh 300'},
    {'name': '6GB - 7 Days', 'price': 'Ksh 700'},
    {'name': '1GB - 1Hr', 'price': 'Ksh 19'},
    {'name': '250MBS - 24 Hrs', 'price': 'Ksh 20'},
    {'name': '1GB - 24 Hrs', 'price': 'Ksh 25'},
    {'name': '1.25GB - Midnight', 'price': 'Ksh 30'},
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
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
                      currentRoute: '/quick-dial',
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
                              'Quick Dial',
                              style: AppTypography.displayMedium,
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Phone Input
                            CustomTextField(
                              label: 'Customer Phone Number',
                              hint: 'Enter customer phone',
                              controller: _phoneController,
                              prefixIcon: Icons.phone,
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Quick Dial Grid - FIXED: Use Wrap for responsive grid
                            Wrap(
                              spacing: 16,
                              runSpacing: 16,
                              children: _quickBundles.map((bundle) {
                                return SizedBox(
                                  width: 100,
                                  child: GestureDetector(
                                    onTap: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Dialing ${bundle['name']} for ${_phoneController.text}',
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      height: 120,
                                      decoration: BoxDecoration(
                                        color: AppColors.darkSurface,
                                        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                                        border: Border.all(color: AppColors.borderColor),
                                      ),
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const Icon(
                                                Icons.phone,
                                                color: AppColors.primaryGreen,
                                                size: 24,
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                bundle['name']!,
                                                textAlign: TextAlign.center,
                                                style: AppTypography.labelMedium.copyWith(
                                                  color: AppColors.primaryGreen,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                bundle['price']!,
                                                style: AppTypography.bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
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
                  currentRoute: '/quick-dial',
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

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<bool>('_isSidebarOpen', _isSidebarOpen));
  }
}
