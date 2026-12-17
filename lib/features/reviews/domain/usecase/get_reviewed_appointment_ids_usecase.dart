import 'package:dartz/dartz.dart';
import 'package:tender/core/error_handler/failure.dart';
import 'package:tender/core/usecase/base_usecase.dart';

import '../../data/repository/reviews_repository.dart';

class GetReviewedAppointmentIdsUseCase implements BaseGetUseCase<Set<String>> {
  final ReviewsRepository repository;

  GetReviewedAppointmentIdsUseCase(this.repository);

  @override
  Future<Either<Failure, Set<String>>> execute() {
    return repository.getReviewedAppointmentIds();
  }
}
