import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppPage {
  dashboard,
  drivers,
  rides,
  wallet,
}

final navigationProvider = StateProvider<AppPage>((ref) => AppPage.dashboard);

String getPageTitle(AppPage page) {
  switch (page) {
    case AppPage.dashboard:
      return 'Dashboard';
    case AppPage.drivers:
      return 'Drivers';
    case AppPage.rides:
      return 'Rides';
    case AppPage.wallet:
      return 'Wallet';
  }
}
