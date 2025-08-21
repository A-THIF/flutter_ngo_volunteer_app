import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    // Split the title if you want separate styling for different parts
    final titleParts = title.split(' ');
    final firstPart = titleParts.take(titleParts.length - 1).join(' ');
    final lastPart = titleParts.isNotEmpty ? titleParts.last : '';

    return AppBar(
      backgroundColor: const Color(0xFFFFD600),
      elevation: 2,
      iconTheme: const IconThemeData(color: Colors.black),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Main title (first part) in Dancing Script
          Text(
            firstPart,
            style: GoogleFonts.dancingScript(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 6),
          // "foundation" (last word) in Noto Sans
          Text(
            lastPart,
            style: GoogleFonts.notoSans(fontSize: 18, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
