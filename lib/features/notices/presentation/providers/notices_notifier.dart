import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/service_locator.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import 'notices_state.dart';

class NoticesNotifier extends Notifier<NoticesState> {
  NoticeRepository get _repo => sl<NoticeRepository>();
  bool _isFetching = false;

  @override
  NoticesState build() {
    Future.microtask(loadNotices);
    return const NoticesState(status: NoticesStatus.loading);
  }

  Future<void> loadNotices({bool showLoading = true}) async {
    if (_isFetching) return;
    _isFetching = true;

    if (showLoading) {
      state = state.copyWith(status: NoticesStatus.loading);
    }

    try {
      final notices = await _repo.getNotices();
      state = state.copyWith(status: NoticesStatus.loaded, notices: notices);
    } catch (_) {
      state = state.copyWith(status: NoticesStatus.error);
    } finally {
      _isFetching = false;
    }
  }

  void setFilter(NoticeFilter filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  /// Expands/collapses a card in place. Marks unread notices read right away.
  Future<bool> toggleNotice(Notice notice) async {
    final isOpening = !state.isExpanded(notice.id);
    final updatedExpanded = {...state.expandedNoticeIds};
    isOpening
        ? updatedExpanded.add(notice.id)
        : updatedExpanded.remove(notice.id);

    state = state.copyWith(expandedNoticeIds: updatedExpanded);

    if (isOpening && !notice.isRead) {
      return setReadStatus(notice.id, isRead: true);
    }
    return true;
  }

  /// Optimistically marks a notice read or unread, rolling back if save fails.
  Future<bool> setReadStatus(String id, {required bool isRead}) async {
    // Double-tap guard while a save is already running for this notice.
    if (state.isSaving(id)) return true;

    final previousNotices = state.notices;
    state = state.copyWith(
      notices: _replaceReadFlag(previousNotices, id, isRead: isRead),
      savingNoticeIds: {...state.savingNoticeIds, id},
    );

    try {
      isRead ? await _repo.markAsRead(id) : await _repo.markAsUnread(id);
      state = state.copyWith(
        savingNoticeIds: {...state.savingNoticeIds}..remove(id),
      );
      return true;
    } catch (_) {
      // Roll back kindly to the previous state.
      state = state.copyWith(
        notices: previousNotices,
        savingNoticeIds: {...state.savingNoticeIds}..remove(id),
      );
      return false;
    }
  }

  /// Optimistically marks every notice as read, rolling back if save fails.
  Future<bool> markAllAsRead() async {
    if (state.isMarkingAllRead || state.unreadCount == 0) return true;

    final previousNotices = state.notices;
    state = state.copyWith(
      notices: previousNotices.map((n) => n.copyWith(isRead: true)).toList(),
      isMarkingAllRead: true,
    );

    try {
      await _repo.markAllAsRead();
      state = state.copyWith(isMarkingAllRead: false);
      return true;
    } catch (_) {
      state = state.copyWith(notices: previousNotices, isMarkingAllRead: false);
      return false;
    }
  }

  List<Notice> _replaceReadFlag(
    List<Notice> list,
    String id, {
    required bool isRead,
  }) {
    return [for (final n in list) n.id == id ? n.copyWith(isRead: isRead) : n];
  }
}

final noticesProvider = NotifierProvider<NoticesNotifier, NoticesState>(
  NoticesNotifier.new,
);
