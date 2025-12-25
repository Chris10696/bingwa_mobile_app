import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileBody;
  final Widget tabletBody;
  final Widget desktopBody;
  
  const ResponsiveLayout({
    Key? key,
    required this.mobileBody,
    required this.tabletBody,
    required this.desktopBody,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          // Mobile layout
          return Scaffold(
            backgroundColor: AppColors.darkBackground,
            body: SafeArea(
              child: mobileBody,
            ),
          );
        } else if (constraints.maxWidth < 900) {
          // Tablet layout
          return Scaffold(
            backgroundColor: AppColors.darkBackground,
            body: SafeArea(
              child: tabletBody,
            ),
          );
        } else {
          // Desktop layout
          return Scaffold(
            backgroundColor: AppColors.darkBackground,
            body: SafeArea(
              child: desktopBody,
            ),
          );
        }
      },
    );
  }
}