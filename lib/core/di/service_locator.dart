import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/notices/data/datasources/mock_notice_api.dart';
import '../../features/notices/data/datasources/notice_local_datasource.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/domain/repositories/notice_repository.dart';

final GetIt sl = GetIt.instance;

/// Registers app dependencies in `get_it`.
/// Presentation layer only reads `sl<NoticeRepository>()` (the domain interface).
Future<void> initDependencies() async {
  if (!sl.isRegistered<SharedPreferences>()) {
    final prefs = await SharedPreferences.getInstance();
    sl.registerSingleton<SharedPreferences>(prefs);
  }

  if (!sl.isRegistered<NoticeLocalDataSource>()) {
    sl.registerLazySingleton(
      () => NoticeLocalDataSource(sl<SharedPreferences>()),
    );
  }

  if (!sl.isRegistered<MockNoticeApi>()) {
    sl.registerLazySingleton(
      () => MockNoticeApi(localDataSource: sl<NoticeLocalDataSource>()),
    );
  }

  if (!sl.isRegistered<NoticeRepository>()) {
    sl.registerLazySingleton<NoticeRepository>(
      () => NoticeRepositoryImpl(sl<MockNoticeApi>()),
    );
  }
}
