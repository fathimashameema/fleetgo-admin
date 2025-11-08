import 'package:fleetgo_admin/presentation/providers/simple_actions_provider.dart';
import 'package:fleetgo_admin/presentation/screens/home/dashboard_screen.dart';
import 'package:fleetgo_admin/presentation/screens/home/drivers_screen.dart';
import 'package:fleetgo_admin/presentation/screens/home/rides_screen.dart';
import 'package:fleetgo_admin/presentation/screens/home/wallet_screen.dart';
import 'package:fleetgo_admin/presentation/widgets/side_menu.dart';
import 'package:fleetgo_admin/presentation/widgets/header_widget.dart';
import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:fleetgo_admin/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(navigationProvider);
    final scaffoldKey = ref.watch(scaffoldKeyProvider);

    return Scaffold(
      key: scaffoldKey,
      drawerEnableOpenDragGesture: false,
      drawer: SideMenu(),
      body: SafeArea(
        child: Row(
          children: [
            if (Responsive.isDesktop(context) || Responsive.isTablet(context))
              Expanded(child: SideMenu()),
            Expanded(
              flex: 5,
              child: Column(
                children: [
                  HeaderWidget(currentPage: currentPage),
                  Expanded(child: _buildPageContent(currentPage)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(AppPage page) {
    switch (page) {
      case AppPage.dashboard:
        return const DashboardScreen();
      case AppPage.drivers:
        return const DriversScreen();
      case AppPage.rides:
        return const RidesScreen();
      case AppPage.wallet:
        return const WalletScreen();
    }
  }
}
