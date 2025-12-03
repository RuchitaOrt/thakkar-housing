import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/screens/MainTabScreen.dart';


class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isbackVisible;
  final PreferredSizeWidget? bottom;
  

  const CommonAppBar({
    Key? key,
    required this.title,
    this.isbackVisible = true,
    this.bottom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
       backgroundColor: CommonColors.white,
      automaticallyImplyLeading: false,
      title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Back button
          isbackVisible?  IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: CommonColors.blacklight),
              onPressed: () {
               Navigator.push(routeGlobalKey.currentContext!,
                                                 MaterialPageRoute(builder: (context) => MainTabScreen()));
              },
            ):Container(),

            // Title and optional stepTitle
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style:  
                    GoogleFonts.mulish(
  fontWeight: FontWeight.w800, // ExtraBold
  color: CommonColors.blackshade,
  fontSize: 22,
)

                    
                  ),
                
                ],
              ),
            ),

          ],
        ),
   
      bottom: bottom, // ✅ Forward to AppBar
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
