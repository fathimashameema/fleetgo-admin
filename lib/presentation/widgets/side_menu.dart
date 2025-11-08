import 'package:fleetgo_admin/presentation/widgets/drawer_content.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SideMenu extends ConsumerWidget {
  const SideMenu({super.key});
  static const double itemHeight = 56;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(navigationProvider);
    final screenWidth = MediaQuery.of(context).size.width;

    return Drawer(
      width:
          screenWidth < 400
              ? screenWidth * 0.5
              : screenWidth < 500
              ? screenWidth * 0.42
              : screenWidth < 650
              ? screenWidth * 0.33
              : screenWidth < 850
              ? screenWidth * 0.22
              : screenWidth * 0.35,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide.none,
        borderRadius: BorderRadius.circular(0),
      ),
      backgroundColor: TColors.backgroundTheme,
      child: Stack(
        children: [
          screenWidth < 230
              ? SizedBox.shrink()
              : AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: 12,
                top:
                    currentPage.index * itemHeight +
                    100 +
                    (itemHeight - itemHeight * 0.4) / 2,
                child: Container(
                  width: 3,
                  height: itemHeight * 0.4,
                  color: TColors.headingTexts,
                ),
              ),
          SingleChildScrollView(child: DrawerContent(screenWidth: screenWidth)),
        ],
      ),
    );
  }
}

