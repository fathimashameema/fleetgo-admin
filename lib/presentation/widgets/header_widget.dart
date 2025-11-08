import 'package:fleetgo_admin/presentation/providers/simple_actions_provider.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:fleetgo_admin/responsive.dart';
import 'package:flutter/material.dart';
import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderWidget extends ConsumerWidget {
  final AppPage currentPage;

  const HeaderWidget({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(navigationProvider);
    final scaffoldKey = ref.watch(scaffoldKeyProvider);

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(width: 0, style: BorderStyle.none),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Responsive.isMobile(context)
                  ? IconButton(
                    onPressed: () {
                      scaffoldKey.currentState?.openDrawer();
                    },
                    icon: Icon(
                      Icons.menu,
                      size: 23,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  )
                  : SizedBox.shrink(),
              SizedBox(width: screenWidth * 0.03),
              screenWidth < 350
                  ? SizedBox.shrink()
                  : Text(
                    currentPage.name[0].toUpperCase() +
                        currentPage.name.substring(1),
                    style: GoogleFonts.arimo(
                      color: Theme.of(context).primaryColorDark,
                      fontWeight: FontWeight.w600,
                      fontSize: 23,
                    ),
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                  ),
            ],
          ),
          screenWidth < 200
              ? SizedBox.shrink()
              : Row(
                children: [
                  IconButton(
                    onPressed: () async {},
                    icon: Image.asset(
                      TImages.notification,
                      height: screenHeight * 0.05,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.005),
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset(
                      TImages.adminProfile,
                      height: screenHeight * 0.07,
                    ),
                  ),
                ],
              ),
        ],
      ),
    );
  }
}
