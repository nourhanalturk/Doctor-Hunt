import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/home_doctor_art.dart';

/// Glass doctor tile used by the My Doctors screen. Tapping it opens the
/// doctor's details through the controller.
Widget modernMyDoctorCard({
  required String name,
  required String imageUrl,
  required VoidCallback onTap,
}) {
  return GlassCard(
    margin: const EdgeInsets.symmetric(
      horizontal: ManagerWidth.w12,
      vertical: ManagerHeight.h6,
    ),
    padding: const EdgeInsets.all(ManagerWidth.w10),
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(ManagerRadius.r20),
          child: SizedBox(
            height: ManagerHeight.h94,
            child: Stack(
              children: [
                const DoctorMediaWaves(),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(ManagerWidth.w3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ManagerColors.glassWhiteStrong,
                        width: ManagerWidth.w2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: ManagerColors.mintShadow,
                          blurRadius: ManagerHeight.h12,
                          offset: Offset(
                            ManagerWidth.w0,
                            ManagerHeight.h4,
                          ),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: SizedBox(
                        width: ManagerWidth.w70,
                        height: ManagerHeight.h70,
                        child: _doctorImage(imageUrl),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: ManagerHeight.h10),
        Text(
          name.trim().isEmpty ? '—' : name.trim(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: ManagerFontFamily.fontFamily,
            fontSize: ManagerFontSize.s14,
            fontWeight: FontWeight.w900,
            color: ManagerColors.mintInk,
          ),
        ),
        const SizedBox(height: ManagerHeight.h6),
        Align(
          alignment: AlignmentDirectional.center,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: ManagerWidth.w8,
              vertical: ManagerHeight.h4,
            ),
            decoration: BoxDecoration(
              color: ManagerColors.mintMist,
              borderRadius: BorderRadius.circular(ManagerRadius.r999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.medical_services_outlined,
                  size: ManagerIconSize.s12,
                  color: ManagerColors.mintPrimary,
                ),
                const SizedBox(width: ManagerWidth.w4),
                Text(
                  ManagerStrings.myDoctor,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s11,
                    fontWeight: FontWeight.w700,
                    color: ManagerColors.mintPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _doctorImage(String imageUrl) {
  if (imageUrl.trim().isEmpty) {
    return Image.asset(
      ManagerImages.defaultDoctorImage,
      fit: BoxFit.cover,
    );
  }
  return Image.network(
    imageUrl.trim(),
    fit: BoxFit.cover,
    cacheWidth: ManagerWidth.w240.toInt(),
    errorBuilder: (_, __, ___) => Image.asset(
      ManagerImages.defaultDoctorImage,
      fit: BoxFit.cover,
    ),
  );
}
