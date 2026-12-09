import 'package:flutter/material.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/modern_action_button.dart';

Widget appointmentDetailsDialog({
  required String doctorName,
  required String contactNumber,
  required dynamic Function()? onPressed,
  String? imagePath,
  String? supportLabel,
}) {
  final hasImage = (imagePath ?? '').trim().isNotEmpty;

  return Dialog(
    backgroundColor: Colors.transparent,
    insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
    child: GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      borderRadius: 28,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 108,
              height: 108,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  colors: [Color(0xFFE6F7EE), Color(0xFFBFEAD2)],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A168A57),
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: ClipOval(
                child: hasImage
                    ? Image.network(
                        imagePath.onNull(),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const _NoImage(),
                      )
                    : const _NoImage(),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              ManagerStrings.viewDetails,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF154734),
              ),
            ),
            const SizedBox(height: 16),
            _DetailRow(
              icon: Icons.person_rounded,
              label: ManagerStrings.doctorName,
              value: doctorName,
            ),
            const SizedBox(height: 10),
            _DetailRow(
              icon: Icons.phone_rounded,
              label: ManagerStrings.contactNumber,
              value: contactNumber.isEmpty ? '-' : contactNumber,
            ),
            if (supportLabel != null && supportLabel.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF6DD),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFF0DFA8)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.volunteer_activism_rounded,
                      size: 18,
                      color: Color(0xFFB07A00),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        supportLabel,
                        style: TextStyle(
                          fontFamily: ManagerFontFamily.fontFamily,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF8A6400),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            ModernActionButton(
              label: ManagerStrings.done,
              icon: Icons.check_rounded,
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    ),
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3FAF6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDCEFE5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F4EC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF168A57)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: 12,
                    color: const Color(0xFF6E7B76),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: 15,
                    color: const Color(0xFF1E2B27),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoImage extends StatelessWidget {
  const _NoImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEAF7F0),
      alignment: Alignment.center,
      child: Text(
        ManagerStrings.noImageAttached,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: ManagerFontFamily.fontFamily,
          fontSize: 12,
          color: const Color(0xFF5F7269),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
