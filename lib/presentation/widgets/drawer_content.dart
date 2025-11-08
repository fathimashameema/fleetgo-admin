import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:fleetgo_admin/presentation/widgets/drawer_list.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawerContent extends ConsumerWidget {
  const DrawerContent({super.key, required this.screenWidth});

  final double screenWidth;

  @override
  Widget build(BuildContext context , WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Image.asset(TImages.logo, height: 100, width: 100)),
        DrawerList(
          index: 0,
          icon: TImages.home,
          title: screenWidth < 280 ? '' : 'Dashboard',
          onClick:
              () =>
                  ref.read(navigationProvider.notifier).state =
                      AppPage.dashboard,
        ),
        DrawerList(
          index: 1,

          icon: TImages.driverIcon,
          title: screenWidth < 280 ? '' : 'Drivers',
          onClick:
              () =>
                  ref.read(navigationProvider.notifier).state = AppPage.drivers,
        ),
        DrawerList(
          index: 2,

          icon: TImages.ride,
          title: screenWidth < 280 ? '' : 'Rides',
          onClick:
              () => ref.read(navigationProvider.notifier).state = AppPage.rides,
        ),
        DrawerList(
          index: 3,

          icon: TImages.wallet,
          title: screenWidth < 280 ? '' : 'Wallet',
          onClick:
              () =>
                  ref.read(navigationProvider.notifier).state = AppPage.wallet,
        ),
      ],
    );
  }
}
