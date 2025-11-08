import 'package:fleetgo_admin/presentation/providers/driver_provider.dart';
import 'package:fleetgo_admin/presentation/widgets/driver_request_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DriverRequestScreen extends ConsumerWidget {
  const DriverRequestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverRequests = ref.watch(requestedDriversProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).primaryColorDark,
            size: 20,
          ),
        ),
        title: Text('Driver Request'),
      ),
      body: driverRequests.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text("Error: $e")),
        data: (drivers) {
          if (drivers.isEmpty) {
            return const Center(child: Text("No driver requests"));
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ListView.builder(
              itemCount: drivers.length,
              itemBuilder: (context, index) {
                final driver = drivers[index];
                return DriverRequestCard(
                  username: driver.name,
                  email: driver.email,
                  profile: driver.profile,
                  onAccept: () async {
                    await ref
                        .read(driverRepositoryProvider)
                        .approveDriver(driver.id);
                  },
                  onReject: () async {
                    await ref
                        .read(driverRepositoryProvider)
                        .rejectDriver(driver.id);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
