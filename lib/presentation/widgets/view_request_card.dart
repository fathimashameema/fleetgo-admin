import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ViewRequestCard extends StatelessWidget {
  const ViewRequestCard({super.key, required this.driverRequests});

  final AsyncValue<int> driverRequests;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text('View Requests', style: TextStyle(color: TColors.textBlack)),
        driverRequests.value != null && driverRequests.value != 0
            ? CircleAvatar(
              radius: 8,
              backgroundColor: Colors.red,
              child: Text(
                '${driverRequests.value}',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            )
            : SizedBox.shrink(),
      ],
    );
  }
}
