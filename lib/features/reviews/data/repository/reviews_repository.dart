import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/core/error_handler/failure.dart';
import 'package:tender/core/error_handler/response_code.dart';
import 'package:tender/core/error_handler/server_failure.dart';
import 'package:tender/core/internet_checker/internet_checker.dart';
import 'package:tender/core/resources/manager_strings.dart';

import '../data_source/reviews_remote_data_source.dart';
import '../request/submit_review_request.dart';

abstract class ReviewsRepository {
  Future<Either<Failure, void>> submitReview(SubmitReviewRequest request);

  Future<Either<Failure, Set<String>>> getReviewedAppointmentIds();
}

class ReviewsRepositoryImpl implements ReviewsRepository {
  final ReviewsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ReviewsRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<Either<Failure, void>> submitReview(
    SubmitReviewRequest request,
  ) async {
    if (!await networkInfo.isConnected) {
      return Left(
        Failure(
          ResponseCode.noInternetConnection,
          ManagerStrings.noInternetConnection,
        ),
      );
    }

    try {
      await remoteDataSource.submitReview(request);
      return const Right(null);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(_messageForPostgrestError(e)));
    } catch (e) {
      return Left(ServerFailure(ManagerStrings.unexpectedError));
    }
  }

  @override
  Future<Either<Failure, Set<String>>> getReviewedAppointmentIds() async {
    if (!await networkInfo.isConnected) {
      return Left(
        Failure(
          ResponseCode.noInternetConnection,
          ManagerStrings.noInternetConnection,
        ),
      );
    }

    try {
      return Right(await remoteDataSource.getReviewedAppointmentIds());
    } on PostgrestException catch (e) {
      return Left(ServerFailure(_messageForPostgrestError(e)));
    } catch (e) {
      return Left(ServerFailure(ManagerStrings.unexpectedError));
    }
  }

  String _messageForPostgrestError(PostgrestException exception) {
    final String message = exception.message.toUpperCase();

    if (exception.code == '23505' || message.contains('DUPLICATE KEY')) {
      return ManagerStrings.reviewAlreadySubmitted;
    }
    if (message.contains('REVIEW_APPOINTMENT_NOT_FOUND')) {
      return ManagerStrings.reviewAppointmentNotFound;
    }
    if (message.contains('REVIEW_APPOINTMENT_NOT_COMPLETED')) {
      return ManagerStrings.reviewOnlyForCompleted;
    }
    if (message.contains('REVIEW_PATIENT_MISMATCH') ||
        message.contains('REVIEW_DOCTOR_MISMATCH')) {
      return ManagerStrings.reviewNotAllowed;
    }

    return ManagerStrings.unexpectedError;
  }
}
