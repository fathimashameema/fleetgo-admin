import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';

class HeaderWidget extends StatelessWidget {
  final AppPage currentPage;

  const HeaderWidget({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: TColors.backgroundTheme,
       
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(TImages.notification, height: 20),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: Image.asset(TImages.adminProfile, height: 35),
          ),
        ],
      ),
    );
  }
}
