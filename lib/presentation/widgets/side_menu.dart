import 'package:fleetgo_admin/presentation/widgets/drawer_list.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SideMenu extends ConsumerWidget {
  const SideMenu({super.key});
  static const double itemHeight = 56;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(navigationProvider);

    return Drawer(
      shape: RoundedRectangleBorder(),
      backgroundColor: TColors.backgroundTheme,
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            left: 12, 
            top: currentPage.index * itemHeight + 100 + (itemHeight - itemHeight * 0.4) / 2, 
            child: Container(
              width: 3,
              height: itemHeight * 0.4, 
              color: TColors.headingTexts,
            ),
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(TImages.logo, height: 100, width: 100),
                ),
                DrawerList(
                  index: 0,
                  icon: TImages.home,
                  title: 'Dashboard',
                  onClick:
                      () =>
                          ref.read(navigationProvider.notifier).state =
                              AppPage.dashboard,
                ),
                DrawerList(
                  index: 1,

                  icon: TImages.driverIcon,
                  title: 'Drivers',
                  onClick:
                      () =>
                          ref.read(navigationProvider.notifier).state =
                              AppPage.drivers,
                ),
                DrawerList(
                  index: 2,

                  icon: TImages.ride,
                  title: 'Rides',
                  onClick:
                      () =>
                          ref.read(navigationProvider.notifier).state =
                              AppPage.rides,
                ),
                DrawerList(
                  index: 3,

                  icon: TImages.wallet,
                  title: 'Wallet',
                  onClick:
                      () =>
                          ref.read(navigationProvider.notifier).state =
                              AppPage.wallet,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
