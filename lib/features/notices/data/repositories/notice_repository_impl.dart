import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_api.dart';
import '../models/notice_model.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._api);

  final MockNoticeApi _api;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    final rawList = await _api.getNotices(unreadOnly: unreadOnly);
    return rawList
        .map((json) => NoticeModel.fromJson(json).toEntity())
        .toList();
  }

  @override
  Future<void> markAsRead(String id) {
    return _api.setReadStatus(id, isRead: true);
  }

  @override
  Future<void> markAsUnread(String id) {
    return _api.setReadStatus(id, isRead: false);
  }

  @override
  Future<int> markAllAsRead() {
    return _api.markAllAsRead();
  }

  @override
  bool get failNextLoad => _api.failNextLoad;

  @override
  set failNextLoad(bool value) => _api.failNextLoad = value;

  @override
  bool get failNextSave => _api.failNextSave;

  @override
  set failNextSave(bool value) => _api.failNextSave = value;

  @override
  bool get emptyNextLoad => _api.emptyNextLoad;

  @override
  set emptyNextLoad(bool value) => _api.emptyNextLoad = value;

  @override
  Future<void> resetLocalReadState() => _api.reset();
}
