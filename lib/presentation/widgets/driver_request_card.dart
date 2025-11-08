import 'package:cached_network_image/cached_network_image.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverRequestCard extends StatelessWidget {
  final String username;
  final String email;
  final void Function()? onReject;
  final void Function()? onAccept;
  final String? profile;

  const DriverRequestCard({
    super.key,
    required this.username,
    required this.email,
    this.onReject,
    this.onAccept,
    this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 60),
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
                radius: 20,
                backgroundColor: Colors.grey[200],
                child:
                    profile == null || profile!.isEmpty
                        ? Image.asset(TImages.adminProfile, fit: BoxFit.cover)
                        : ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: profile!,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                            placeholder:
                                (context, url) =>
                                    CircularProgressIndicator(strokeWidth: 2),
                            errorWidget:
                                (context, url, error) => Icon(Icons.error),
                          ),
                        ),
              ),

              SizedBox(width: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    username,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: TColors.textBlack,
                    ),
                  ),
                  Text(
                    email,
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
                  onPressed: onAccept,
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
                  onPressed: onReject,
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
