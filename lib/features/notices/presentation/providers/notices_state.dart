import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

enum NoticesStatus { loading, loaded, error }

enum NoticeFilter { all, unread, exams, classes, general }

class NoticesState {
  const NoticesState({
    this.status = NoticesStatus.loading,
    this.notices = const [],
    this.selectedFilter = NoticeFilter.all,
    this.expandedNoticeIds = const {},
    this.savingNoticeIds = const {},
    this.isMarkingAllRead = false,
  });

  final NoticesStatus status;
  final List<Notice> notices;
  final NoticeFilter selectedFilter;
  final Set<String> expandedNoticeIds;
  final Set<String> savingNoticeIds;
  final bool isMarkingAllRead;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    return switch (selectedFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams => notices
          .where((n) => n.category == NoticeCategory.exams)
          .toList(),
      NoticeFilter.classes => notices
          .where((n) => n.category == NoticeCategory.classes)
          .toList(),
      NoticeFilter.general => notices
          .where((n) => n.category == NoticeCategory.general)
          .toList(),
    };
  }

  bool isExpanded(String id) => expandedNoticeIds.contains(id);

  bool isSaving(String id) => savingNoticeIds.contains(id);

  NoticesState copyWith({
    NoticesStatus? status,
    List<Notice>? notices,
    NoticeFilter? selectedFilter,
    Set<String>? expandedNoticeIds,
    Set<String>? savingNoticeIds,
    bool? isMarkingAllRead,
  }) {
    return NoticesState(
      status: status ?? this.status,
      notices: notices ?? this.notices,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      expandedNoticeIds: expandedNoticeIds ?? this.expandedNoticeIds,
      savingNoticeIds: savingNoticeIds ?? this.savingNoticeIds,
      isMarkingAllRead: isMarkingAllRead ?? this.isMarkingAllRead,
    );
  }
}
