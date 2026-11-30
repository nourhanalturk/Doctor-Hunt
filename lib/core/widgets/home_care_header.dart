import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/home_doctor_art.dart';

class HomeCareHeader extends StatelessWidget {
  const HomeCareHeader({
    super.key,
    required this.userName,
    required this.userImage,
    required this.onProfileTap,
    this.searchPanel,
    this.onMenuTap,
  });

  final String userName;
  final String userImage;
  final VoidCallback onProfileTap;
  final Widget? searchPanel;

  /// Shown only when the home screen lives inside the sliding menu container.
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(ManagerRadius.r28),
            bottomRight: Radius.circular(ManagerRadius.r28),
          ),
          child: Container(
            height: ManagerHeight.h186,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topEnd,
                end: AlignmentDirectional.bottomStart,
                colors: [
                  ManagerColors.mintLight,
                  ManagerColors.mintMist,
                ],
              ),
            ),
            child: Stack(
              children: [
                const HomeHeaderWaves(),
                if (onMenuTap != null)
                  PositionedDirectional(
                    start: ManagerWidth.w16,
                    top: ManagerHeight.h16,
                    child: InkWell(
                      onTap: onMenuTap,
                      borderRadius: BorderRadius.circular(ManagerRadius.r999),
                      child: Container(
                        width: ManagerWidth.w42,
                        height: ManagerHeight.h42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ManagerColors.glassWhite,
                          border: Border.all(
                            color: ManagerColors.glassWhiteBorder,
                            width: ManagerWidth.w1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ManagerColors.mintShadow,
                              blurRadius: ManagerHeight.h10,
                              offset: Offset(
                                ManagerWidth.w0,
                                ManagerHeight.h4,
                              ),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.menu_rounded,
                          size: ManagerIconSize.s20,
                          color: ManagerColors.mintInk,
                        ),
                      ),
                    ),
                  ),
                PositionedDirectional(
                  start:
                      onMenuTap != null ? ManagerWidth.w68 : ManagerWidth.w20,
                  end: ManagerWidth.w110,
                  top: ManagerHeight.h24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '👋 ${ManagerStrings.hi}$userName',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: getMediumTextStyle(
                          fontSize: ManagerFontSize.s15,
                          color: ManagerColors.mintText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: ManagerHeight.h6),
                      Text(
                        ManagerStrings.findYourDoctor,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: ManagerFontFamily.fontFamily,
                          fontSize: ManagerFontSize.s30,
                          height: 1.15,
                          fontWeight: FontWeight.w900,
                          color: ManagerColors.mintInk,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                PositionedDirectional(
                  end: ManagerWidth.w20,
                  top: ManagerHeight.h0,
                  bottom: ManagerHeight.h0,
                  child: Center(
                    child: InkWell(
                      onTap: onProfileTap,
                      borderRadius: BorderRadius.circular(ManagerRadius.r999),
                      child: Container(
                        padding: EdgeInsets.all(ManagerWidth.w3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ManagerColors.glassWhiteBorder,
                            width: ManagerWidth.w3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ManagerColors.mintShadow,
                              blurRadius: ManagerHeight.h16,
                              offset: Offset(
                                ManagerWidth.w0,
                                ManagerHeight.h6,
                              ),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: SizedBox(
                            width: ManagerWidth.w76,
                            height: ManagerHeight.h76,
                            child: userImage.isEmpty
                                ? Image.asset(
                                    ManagerImages.defaultDoctorImage,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    userImage,
                                    fit: BoxFit.cover,
                                    cacheWidth: ManagerWidth.w240.toInt(),
                                    errorBuilder: (_, __, ___) => Image.asset(
                                      ManagerImages.defaultDoctorImage,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (searchPanel != null)
          Positioned(
            left: ManagerWidth.w20,
            right: ManagerWidth.w20,
            bottom: -ManagerHeight.h28,
            child: searchPanel!,
          ),
      ],
    );
  }
}
