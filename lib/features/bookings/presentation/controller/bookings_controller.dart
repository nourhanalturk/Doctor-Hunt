import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_state_render_dialog/flutter_state_render_dialog.dart';
import 'package:get/get.dart';

import 'package:tender/config/di/di.dart';
import 'package:tender/core/widgets/review_dialog.dart';
import 'package:tender/features/bookings/data/request/get_doctor_request.dart';
import 'package:tender/features/bookings/domain/usecase/get_appointments_usecase.dart';
import 'package:tender/features/bookings/domain/usecase/get_doctor_usecase.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/features/doctor_appointment/domain/model/appointment_model.dart';
import 'package:tender/features/reviews/data/request/submit_review_request.dart';
import 'package:tender/features/reviews/domain/usecase/get_reviewed_appointment_ids_usecase.dart';
import 'package:tender/features/reviews/domain/usecase/submit_review_usecase.dart';

class BookingsController extends GetxController {
  static const String statusPending = 'pending';
  static const String statusConfirmed = 'confirmed';
  static const String statusDone = 'done';
  static const String statusCompleted = 'completed';
  static const String statusCancelled = 'cancelled';
  static const String statusCanceled = 'canceled';

  List<AppointmentModel> userBookingsAppointments = [];
  List<AppointmentModel> completedAppointments = [];
  Set<String> reviewedAppointmentIds = <String>{};

  List<AppointmentModel> get normalAppointments => userBookingsAppointments
      .where((appointment) => appointment.consultationType != 'supported')
      .toList();

  List<AppointmentModel> get supportedAppointments => userBookingsAppointments
      .where((appointment) => appointment.consultationType == 'supported')
      .toList();

  bool get hasAnyAppointments =>
      userBookingsAppointments.isNotEmpty || completedAppointments.isNotEmpty;

  int get totalAppointmentsCount =>
      userBookingsAppointments.length + completedAppointments.length;

  bool isLoading = false;

  getUserAppointments() async {
    isLoading = true;
    update();
    GetAppointmentsUseCase useCase = instance<GetAppointmentsUseCase>();
    final result = await useCase.execute();
    await result.fold(
      (l) async {
        isLoading = false;
        update();
        dialogRender(
          context: Get.context!,
          stateRenderType: StateRenderType.popUpErrorState,
          message: l.message,
          title: '',
        );
      },
      (r) async {
        final now = DateTime.now();
        final startOfToday = DateTime(now.year, now.month, now.day);

        final visibleAppointments = r.where((appointment) {
          return !isCancelled(appointment);
        }).toList();

        userBookingsAppointments = visibleAppointments.where((appointment) {
          if (appointment.appointmentTime.isBefore(startOfToday)) {
            return false;
          }
          return !isCompleted(appointment);
        }).toList()
          ..sort(
            (a, b) => a.appointmentTime.compareTo(b.appointmentTime),
          );

        completedAppointments = visibleAppointments.where(isCompleted).toList()
          ..sort(
            (a, b) => b.appointmentTime.compareTo(a.appointmentTime),
          );

        await loadReviewedAppointmentIds();

        isLoading = false;
        update();
      },
    );
  }

  Future<void> loadReviewedAppointmentIds() async {
    final result = await instance<GetReviewedAppointmentIdsUseCase>().execute();

    result.fold(
      (failure) {},
      (ids) => reviewedAppointmentIds = ids,
    );
  }

  bool isCompleted(AppointmentModel appointment) {
    final status = appointment.status.trim().toLowerCase();
    return status == statusDone || status == statusCompleted;
  }

  bool isCancelled(AppointmentModel appointment) {
    final status = appointment.status.trim().toLowerCase();
    return status == statusCancelled || status == statusCanceled;
  }

  bool canReview(AppointmentModel appointment) =>
      isCompleted(appointment) &&
      !reviewedAppointmentIds.contains(appointment.appointmentId);

  void openReviewDialog(AppointmentModel appointment) {
    Get.dialog(
      ReviewDialog(
        patientName: appointment.dependentName,
        onSubmit: (rating, comment) {
          Get.back();
          submitReview(appointment, rating: rating, comment: comment);
        },
      ),
    );
  }

  Future<void> submitReview(
    AppointmentModel appointment, {
    required int rating,
    String? comment,
  }) async {
    final result = await instance<SubmitReviewUseCase>().execute(
      SubmitReviewRequest(
        appointmentId: appointment.appointmentId,
        doctorId: appointment.doctorId,
        patientId: appointment.patientId,
        rating: rating,
        comment: comment,
      ),
    );

    result.fold(
      (failure) {
        dialogRender(
          context: Get.context!,
          stateRenderType: StateRenderType.popUpErrorState,
          message: failure.message,
          title: '',
        );
      },
      (_) {
        reviewedAppointmentIds = <String>{
          ...reviewedAppointmentIds,
          appointment.appointmentId,
        };
        update();
        dialogRender(
          context: Get.context!,
          stateRenderType: StateRenderType.popUpSuccessState,
          message: ManagerStrings.reviewThanks,
          title: '',
        );
      },
    );
  }

  String formatDate(DateTime dateTime) => DateFormat('d MMM').format(dateTime);

  String formatTime(DateTime dateTime) => DateFormat('h:mm a').format(dateTime);

  String statusLabel(String status) {
    final normalized = status.trim().toLowerCase();
    if (normalized == statusDone || normalized == statusCompleted) {
      return ManagerStrings.done;
    }
    if (normalized == statusCancelled || normalized == statusCanceled) {
      return ManagerStrings.cancel;
    }
    if (normalized == statusConfirmed) {
      return ManagerStrings.appointmentConfirmed;
    }
    return ManagerStrings.appointmentPending;
  }

  String? supportStatusLabel(AppointmentModel model) {
    if (model.consultationType != 'supported') return null;
    switch (model.supportStatus) {
      case 'approved':
        return ManagerStrings.supportApproved;
      case 'rejected':
        return ManagerStrings.supportRejected;
      case 'pending':
      default:
        return ManagerStrings.supportedConsultation;
    }
  }

  String doctorName = '';

  getDoctorName(int id) async {
    GetDoctorUseCase useCase = instance<GetDoctorUseCase>();
    (await useCase.execute(GetDoctorRequest(doctorId: id))).fold(
      (l) {},
      (doctor) {
        doctorName = doctor.name;
        update();
      },
    );
  }

  @override
  void onInit() {
    getUserAppointments();
    super.onInit();
  }
}
