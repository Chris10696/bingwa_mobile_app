import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_typography.dart';


class SidebarNavigation extends StatefulWidget {
  final String currentRoute;
  final Function(String route) onNavigate;
  final bool isOpen;
  final VoidCallback onToggle;
  
  const SidebarNavigation({
    Key? key,
    required this.currentRoute,
    required this.onNavigate,
    required this.isOpen,
    required this.onToggle,
  }) : super(key: key);
  
  @override
  State<SidebarNavigation> createState() => _SidebarNavigationState();
}


class _SidebarNavigationState extends State<SidebarNavigation> {
  final List<Map<String, dynamic>> _items = [
    {'icon': Icons.home, 'label': 'Home', 'route': '/home'},
    {'icon': Icons.local_offer, 'label': 'Offers', 'route': '/offers'},
    {'icon': Icons.phone, 'label': 'Quick Dial', 'route': '/quick-dial'},
    {'icon': Icons.autorenew, 'label': 'Auto Renewal', 'route': '/auto-renewal'},
    {'icon': Icons.link, 'label': 'Site Link', 'route': '/site-link'},
    {'icon': Icons.subscriptions, 'label': 'Subscriptions', 'route': '/subscriptions'},
    {'icon': Icons.message, 'label': 'Auto Replies', 'route': '/auto-replies'},
    {'icon': Icons.hub, 'label': 'Hybrid Connect', 'route': '/hybrid-connect'},
    {'icon': Icons.settings, 'label': 'Settings', 'route': '/settings'},
    {'icon': Icons.system_update, 'label': 'Check Updates', 'route': '/check-updates'},
  ];
  
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: widget.isOpen ? AppDimensions.sidebarWidthExpanded : AppDimensions.sidebarWidthCollapsed,
      color: AppColors.darkSurface,
      child: Column(
        children: [
          // Header with Logo/App Name
          Container(
            height: 70,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'B',
                      style: AppTypography.headlineSmall.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
                if (widget.isOpen) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Bingwa',
                      style: AppTypography.headlineSmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          const Divider(color: AppColors.borderColor, height: 1),
          
          // Navigation Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                final isActive = widget.currentRoute == item['route'];
                
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primaryGreen.withOpacity(0.2) : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                    border: isActive ? Border.all(color: AppColors.primaryGreen, width: 1.5) : null,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        widget.onNavigate(item['route'] as String);
                        // Auto-collapse sidebar on mobile after navigation
                        if (MediaQuery.of(context).size.width < 768) {
                          widget.onToggle();
                        }
                      },
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: widget.isOpen ? 16 : 12,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              item['icon'] as IconData,
                              color: isActive ? AppColors.primaryGreen : AppColors.textSecondary,
                              size: 24,
                            ),
                            if (widget.isOpen) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item['label'] as String,
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: isActive ? AppColors.primaryGreen : AppColors.textSecondary,
                                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Toggle Sidebar Button
          Container(
            padding: const EdgeInsets.all(8),
            child: IconButton(
              icon: Icon(
                widget.isOpen ? Icons.chevron_left : Icons.chevron_right,
                color: AppColors.textSecondary,
                size: 24,
              ),
              onPressed: widget.onToggle,
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;
  
  const PlaceholderScreen({
    Key? key,
    required this.title,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Center(
          child: Text(
            '$title - Coming Soon',
            style: AppTypography.displayMedium,
          ),
        ),
      ),
    );
  }
}
