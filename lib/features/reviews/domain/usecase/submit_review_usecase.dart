import 'package:dartz/dartz.dart';
import 'package:tender/core/error_handler/failure.dart';
import 'package:tender/core/usecase/base_usecase.dart';

import '../../data/repository/reviews_repository.dart';
import '../../data/request/submit_review_request.dart';

class SubmitReviewUseCase implements BaseUseCase<SubmitReviewRequest, void> {
  final ReviewsRepository repository;

  SubmitReviewUseCase(this.repository);

  @override
  Future<Either<Failure, void>> execute(SubmitReviewRequest request) {
    return repository.submitReview(request);
  }
}
