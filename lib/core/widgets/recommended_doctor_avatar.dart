import 'package:flutter/material.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/features/home/domain/model/home_data_model.dart';

class RecommendedDoctorAvatar extends StatelessWidget {
  const RecommendedDoctorAvatar({
    super.key,
    required this.model,
    this.onTap,
  });

  final HomeModel model;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final String name = model.name.onNull();
    final String specialty = (model.specialty ?? '').trim().isEmpty
        ? ManagerStrings.unknown
        : (model.specialty ?? '').trim();
    final String image = (model.image ?? '').trim();
    final double rating = model.rating ?? 0;
    final ImageProvider imageProvider = image.isEmpty
        ? const AssetImage(ManagerImages.defaultDoctorImage)
        : (image.startsWith('http') ? NetworkImage(image) : AssetImage(image))
            as ImageProvider;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ManagerRadius.r12),
      child: SizedBox(
        width: ManagerWidth.w80,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(ManagerWidth.w4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: <Color>[
                    ManagerColors.primaryColor,
                    ManagerColors.lightGreen,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: ManagerColors.primaryColor.withOpacity(
                      ManagerOpacity.op0_18,
                    ),
                    blurRadius: ManagerRadius.r12,
                    offset: Offset(ManagerWidth.w0, ManagerHeight.h6),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: ManagerRadius.r30,
                backgroundColor: ManagerColors.white,
                backgroundImage: imageProvider,
              ),
            ),
            SizedBox(height: ManagerHeight.h8),
            Text(
              name.isEmpty ? ManagerStrings.myDoctor : name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ManagerColors.black,
                fontSize: ManagerFontSize.s12,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: ManagerHeight.h2),
            Text(
              specialty,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ManagerColors.mutedText,
                fontSize: ManagerFontSize.s11,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: ManagerHeight.h4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  ManagerIcons.star,
                  size: ManagerIconSize.s12,
                  color: ManagerColors.yellow,
                ),
                SizedBox(width: ManagerWidth.w4),
                Text(
                  rating.toStringAsFixed(1),
                  style: TextStyle(
                    color: ManagerColors.black,
                    fontSize: ManagerFontSize.s11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
