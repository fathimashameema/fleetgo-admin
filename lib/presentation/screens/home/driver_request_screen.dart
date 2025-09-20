import 'package:fleetgo_admin/presentation/widgets/driver_request_card.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverRequestScreen extends StatelessWidget {
  const DriverRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            DriverRequestCard(),
          ],
        ),
      ),
    );
  }
}

