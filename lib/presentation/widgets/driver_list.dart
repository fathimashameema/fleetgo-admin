import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverList extends StatelessWidget {
  const DriverList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(TImages.adminProfile),
              radius: 20,
            ),
            SizedBox(width: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('User name', style: GoogleFonts.inter(fontSize: 16)),
                Text('Email@gmail.com', style: GoogleFonts.inter(fontSize: 10)),
              ],
            ),
          ],
        ),
        SizedBox(
          width: 80,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              side: const BorderSide(color: Colors.green),
            ),

            child: Text('View', style: TextStyle(color: Colors.green)),
          ),
        ),
      ],
    );
  }
}
