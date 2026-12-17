import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/modern_action_button.dart';

/// Patient feedback dialog: 1-5 stars plus an optional written comment.
/// Rendering only. The caller decides what to do with the submitted values.
class ReviewDialog extends StatefulWidget {
  const ReviewDialog({
    super.key,
    required this.onSubmit,
    this.patientName,
  });

  final void Function(int rating, String? comment) onSubmit;
  final String? patientName;

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  static const int _maxRating = 5;
  static const int _maxCommentLength = 500;

  final TextEditingController _commentController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _selectRating(int value) {
    setState(() => _rating = value);
  }

  void _submit() {
    final String comment = _commentController.text.trim();
    widget.onSubmit(_rating, comment.isEmpty ? null : comment);
  }

  @override
  Widget build(BuildContext context) {
    final String patientName = (widget.patientName ?? '').trim();

    return Dialog(
      backgroundColor: ManagerColors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h24,
      ),
      child: GlassCard(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.w20,
          vertical: ManagerHeight.h22,
        ),
        borderRadius: ManagerRadius.r28,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                ManagerStrings.reviewDialogTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s22,
                  fontWeight: FontWeight.w800,
                  color: ManagerColors.mintInk,
                ),
              ),
              const SizedBox(height: ManagerHeight.h6),
              Text(
                ManagerStrings.reviewDialogSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s13,
                  color: ManagerColors.mutedText,
                ),
              ),
              if (patientName.isNotEmpty) ...[
                const SizedBox(height: ManagerHeight.h10),
                Text(
                  patientName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s14,
                    fontWeight: FontWeight.w700,
                    color: ManagerColors.mintText,
                  ),
                ),
              ],
              const SizedBox(height: ManagerHeight.h16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_maxRating, (index) {
                  final int value = index + 1;
                  final bool selected = value <= _rating;

                  return InkResponse(
                    onTap: () => _selectRating(value),
                    radius: ManagerRadius.r28,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ManagerWidth.w4,
                      ),
                      child: Icon(
                        selected
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: ManagerIconSize.s40,
                        color: selected
                            ? ManagerColors.yellow
                            : ManagerColors.lightGrey,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: ManagerHeight.h16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w12,
                  vertical: ManagerHeight.h4,
                ),
                decoration: BoxDecoration(
                  color: ManagerColors.mintSurface,
                  borderRadius: BorderRadius.circular(ManagerRadius.r20),
                  border: Border.all(color: ManagerColors.mintSoftBorder),
                ),
                child: TextField(
                  controller: _commentController,
                  maxLines: 3,
                  maxLength: _maxCommentLength,
                  textCapitalization: TextCapitalization.sentences,
                  keyboardType: TextInputType.multiline,
                  cursorColor: ManagerColors.mintPrimary,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s14,
                    color: ManagerColors.mintInk,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: ManagerStrings.reviewCommentHint,
                    hintStyle: TextStyle(
                      fontFamily: ManagerFontFamily.fontFamily,
                      fontSize: ManagerFontSize.s13,
                      color: ManagerColors.mutedText,
                    ),
                    counterStyle: TextStyle(
                      fontFamily: ManagerFontFamily.fontFamily,
                      fontSize: ManagerFontSize.s11,
                      color: ManagerColors.mutedText,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: ManagerHeight.h12),
              ModernActionButton(
                label: ManagerStrings.reviewSubmit,
                icon: Icons.send_rounded,
                enabled: _rating > 0,
                onPressed: _submit,
              ),
              const SizedBox(height: ManagerHeight.h4),
              TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                style: TextButton.styleFrom(
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  ManagerStrings.cancel,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s13,
                    fontWeight: FontWeight.w600,
                    color: ManagerColors.mutedText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
