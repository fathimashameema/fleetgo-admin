import 'package:fleetgo_admin/presentation/providers/driver_provider.dart';
import 'package:fleetgo_admin/presentation/screens/home/driver_request_screen.dart';
import 'package:fleetgo_admin/presentation/widgets/driver_list.dart';
import 'package:fleetgo_admin/presentation/widgets/view_request_card.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DriversScreen extends ConsumerWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeDrivers = ref.watch(activeDriversProvider);
    final driverRequests = ref.watch(requestedDriversNum);
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(25),
        margin: EdgeInsets.fromLTRB(20, 0, 20, 5),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColorDark.withAlpha(40),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Active Drivers',
                  style: TextStyle(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: 25,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (ctx) => DriverRequestScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      side: const BorderSide(color: Colors.transparent),
                      backgroundColor: TColors.backgroundTheme,
                    ),

                    child: ViewRequestCard(driverRequests: driverRequests),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            activeDrivers.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text("Error: $e")),
              data: (drivers) {
                if (drivers.isEmpty) {
                  return const Center(child: Text("No active drivers found !"));
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: drivers.length,
                  itemBuilder: (context, index) {
                    final driver = drivers[index];
                    return DriverList(
                      username: driver.name,
                      email: driver.email,
                      profile: driver.profile,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
