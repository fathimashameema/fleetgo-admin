import 'package:cached_network_image/cached_network_image.dart';
import 'package:fleetgo_admin/resources/images/images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriverList extends StatelessWidget {
  final String username;
  final String email;
  final String? profile;
  const DriverList({
    super.key,
    required this.username,
    required this.email,
    this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
                Text(username, style: GoogleFonts.inter(fontSize: 16)),
                Text(email, style: GoogleFonts.inter(fontSize: 10)),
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
