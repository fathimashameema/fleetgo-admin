import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverRequestCard extends StatelessWidget {
  const DriverRequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: TColors.backgroundTheme,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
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
                  Text(
                    'User name',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: TColors.textBlack,
                    ),
                  ),
                  Text(
                    'Email@gmail.com',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w400,

                      fontSize: 10,
                      color: TColors.textBlack,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              SizedBox(
                width: 100,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    side: const BorderSide(color: Colors.green),
                    backgroundColor: Colors.green,
                  ),

                  child: Text('Accept', style: TextStyle(color: Colors.white)),
                ),
              ),
              SizedBox(height: 5),
              SizedBox(
                width: 100,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    backgroundColor: Colors.red,
                  ),

                  child: Text('Reject', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
