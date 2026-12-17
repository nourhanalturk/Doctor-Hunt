import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/booking_appointment_card.dart';
import 'package:tender/core/widgets/booking_care_header.dart';
import 'package:tender/core/widgets/booking_empty_state.dart';
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/features/bookings/presentation/controller/bookings_controller.dart';
import 'package:tender/features/bookings/presentation/view/widget/appointment_details_dialog.dart';
import 'package:tender/features/main_home/presentation/controller/main_home_controller.dart';

class BookingsView extends StatelessWidget {
  const BookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingsController>(
      builder: (controller) {
        return RefreshIndicator(
          onRefresh: () => controller.getUserAppointments(),
          child: AppScaffold(
            body: ListView(
              padding: const EdgeInsets.only(bottom: 96),
              children: [
                BookingCareHeader(
                  count: controller.totalAppointmentsCount,
                ),
                const SizedBox(height: 34),
                if (controller.isLoading &&
                    controller.userBookingsAppointments.isEmpty)
                  const SizedBox(
                    height: 260,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF168A57),
                      ),
                    ),
                  ),
                if (!controller.isLoading && !controller.hasAnyAppointments)
                  bookingEmptyState(
                    onPressed: () =>
                        Get.find<MainHomeController>().changeBottomNavIndex(0),
                  ),
                if (!controller.isLoading && controller.hasAnyAppointments) ...[
                  if (controller.normalAppointments.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 20,
                        end: 20,
                        bottom: 14,
                      ),
                      child: Text(
                        ManagerStrings.upcomingAppointments,
                        style: TextStyle(
                          fontFamily: ManagerFontFamily.fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E2422),
                        ),
                      ),
                    ),
                    ...controller.normalAppointments.map(
                      (model) => bookingAppointmentCard(
                        patientName: model.dependentName ?? '',
                        imageUrl: model.dependentImageUrl,
                        date: controller.formatDate(model.appointmentTime),
                        time: controller.formatTime(model.appointmentTime),
                        statusLabel: controller.statusLabel(model.status),
                        onDetails: () async {
                          await controller.getDoctorName(model.doctorId);
                          Get.dialog(
                            appointmentDetailsDialog(
                              doctorName: controller.doctorName,
                              contactNumber: model.contactNumber ?? '',
                              imagePath: model.dependentImageUrl,
                              onPressed: () => Get.back(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  if (controller.supportedAppointments.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 20,
                        end: 20,
                        top: 8,
                        bottom: 14,
                      ),
                      child: Text(
                        ManagerStrings.supportedAppointments,
                        style: TextStyle(
                          fontFamily: ManagerFontFamily.fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E2422),
                        ),
                      ),
                    ),
                    ...controller.supportedAppointments.map(
                      (model) => bookingAppointmentCard(
                        patientName: model.dependentName ?? '',
                        imageUrl: model.dependentImageUrl,
                        date: controller.formatDate(model.appointmentTime),
                        time: controller.formatTime(model.appointmentTime),
                        supportLabel: controller.supportStatusLabel(model),
                        onDetails: () async {
                          await controller.getDoctorName(model.doctorId);
                          Get.dialog(
                            appointmentDetailsDialog(
                              doctorName: controller.doctorName,
                              contactNumber: model.contactNumber ?? '',
                              imagePath: model.dependentImageUrl,
                              supportLabel: controller.supportStatusLabel(model),
                              onPressed: () => Get.back(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  if (controller.completedAppointments.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: ManagerWidth.w20,
                        end: ManagerWidth.w20,
                        top: ManagerHeight.h8,
                        bottom: ManagerHeight.h14,
                      ),
                      child: Text(
                        ManagerStrings.completedConsultations,
                        style: TextStyle(
                          fontFamily: ManagerFontFamily.fontFamily,
                          fontSize: ManagerFontSize.s18,
                          fontWeight: FontWeight.w700,
                          color: ManagerColors.mintInk,
                        ),
                      ),
                    ),
                    ...controller.completedAppointments.map(
                      (model) {
                        final bool canReview = controller.canReview(model);

                        return bookingAppointmentCard(
                          patientName: model.dependentName ?? '',
                          imageUrl: model.dependentImageUrl,
                          date: controller.formatDate(model.appointmentTime),
                          time: controller.formatTime(model.appointmentTime),
                          statusLabel: ManagerStrings.done,
                          reviewLabel: canReview
                              ? ManagerStrings.rateYourVisit
                              : ManagerStrings.reviewSubmitted,
                          onReview: canReview
                              ? () => controller.openReviewDialog(model)
                              : null,
                          onDetails: () async {
                            await controller.getDoctorName(model.doctorId);
                            Get.dialog(
                              appointmentDetailsDialog(
                                doctorName: controller.doctorName,
                                contactNumber: model.contactNumber ?? '',
                                imagePath: model.dependentImageUrl,
                                onPressed: () => Get.back(),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
