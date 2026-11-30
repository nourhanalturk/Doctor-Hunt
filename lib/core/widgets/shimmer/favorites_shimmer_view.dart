import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

/// Legacy shimmer body kept for callers that still use it. It no longer
/// creates an InkWell without a Material ancestor (the old custom app bar did).
class FavoritesShimmerView extends StatelessWidget {
  const FavoritesShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ManagerColors.transparent,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(ManagerWidth.w20),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                ManagerStrings.favoriteDoctors,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s22,
                  fontWeight: FontWeight.w900,
                  color: ManagerColors.mintInk,
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(ManagerWidth.w20),
              itemCount: 6,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: ManagerWidth.w10,
                mainAxisSpacing: ManagerWidth.w10,
                mainAxisExtent: ManagerHeight.h200,
              ),
              itemBuilder: (_, __) => Shimmer.fromColors(
                baseColor: ManagerColors.mintMist,
                highlightColor: ManagerColors.white,
                child: GlassCard(
                  padding: const EdgeInsets.all(ManagerWidth.w10),
                  child: Container(
                    height: ManagerHeight.h94,
                    decoration: BoxDecoration(
                      color: ManagerColors.white,
                      borderRadius: BorderRadius.circular(ManagerRadius.r20),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
