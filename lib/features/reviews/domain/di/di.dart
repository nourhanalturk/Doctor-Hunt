import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/internet_checker/internet_checker.dart';

import '../../data/data_source/reviews_remote_data_source.dart';
import '../../data/repository/reviews_repository.dart';
import '../usecase/get_reviewed_appointment_ids_usecase.dart';
import '../usecase/submit_review_usecase.dart';

initReviewsRequest() {
  if (!GetIt.I.isRegistered<ReviewsRemoteDataSource>()) {
    instance.registerLazySingleton<ReviewsRemoteDataSource>(
      () => ReviewsRemoteDataSourceImpl(instance<SupabaseClient>()),
    );
  }

  if (!GetIt.I.isRegistered<ReviewsRepository>()) {
    instance.registerLazySingleton<ReviewsRepository>(
      () => ReviewsRepositoryImpl(
        instance<ReviewsRemoteDataSource>(),
        instance<NetworkInfo>(),
      ),
    );
  }

  if (!GetIt.I.isRegistered<SubmitReviewUseCase>()) {
    instance.registerFactory<SubmitReviewUseCase>(
      () => SubmitReviewUseCase(instance<ReviewsRepository>()),
    );
  }

  if (!GetIt.I.isRegistered<GetReviewedAppointmentIdsUseCase>()) {
    instance.registerFactory<GetReviewedAppointmentIdsUseCase>(
      () => GetReviewedAppointmentIdsUseCase(instance<ReviewsRepository>()),
    );
  }
}

disposeReviewsRequest() {
  if (GetIt.I.isRegistered<GetReviewedAppointmentIdsUseCase>()) {
    instance.unregister<GetReviewedAppointmentIdsUseCase>();
  }

  if (GetIt.I.isRegistered<SubmitReviewUseCase>()) {
    instance.unregister<SubmitReviewUseCase>();
  }

  if (GetIt.I.isRegistered<ReviewsRepository>()) {
    instance.unregister<ReviewsRepository>();
  }

  if (GetIt.I.isRegistered<ReviewsRemoteDataSource>()) {
    instance.unregister<ReviewsRemoteDataSource>();
  }
}
