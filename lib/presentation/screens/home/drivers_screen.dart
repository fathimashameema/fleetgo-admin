import 'package:fleetgo_admin/presentation/screens/home/driver_request_screen.dart';
import 'package:fleetgo_admin/presentation/widgets/driver_list.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter/material.dart';

class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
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

                      child: Text(
                        'View Requests ',
                        style: TextStyle(color: TColors.textBlack),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              DriverList(),
            ],
          ),
        ),
      ),
    );
  }
}
