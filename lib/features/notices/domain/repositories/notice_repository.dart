import '../entities/notice.dart';

abstract class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  bool get failNextLoad;
  set failNextLoad(bool value);

  bool get failNextSave;
  set failNextSave(bool value);

  bool get emptyNextLoad;
  set emptyNextLoad(bool value);

  Future<void> resetLocalReadState();
}
