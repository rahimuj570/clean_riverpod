import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../domain/entities/notice.dart';
import '../providers/notices_notifier.dart';
import '../providers/notices_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_states.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesProvider);
    final notifier = ref.read(noticesProvider.notifier);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final isBangla = context.locale.languageCode == 'bn';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: spacing.lg,
        title: Row(
          children: [
            Flexible(
              child: Text(
                'app_title'.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (state.status == NoticesStatus.loaded &&
                state.unreadCount > 0) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.primarySoft,
                  borderRadius: BorderRadius.circular(spacing.chipRadius),
                ),
                child: Text(
                  '${state.unreadCount}',
                  style: TextStyle(
                    color: colors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (state.status == NoticesStatus.loaded && state.unreadCount > 0)
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: spacing.sm),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: state.isMarkingAllRead
                  ? null
                  : () => _markAllRead(context, notifier),
              child: Text(
                'mark_all_read'.tr(),
                style: TextStyle(
                  color: colors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'tooltip_language'.tr(),
            onPressed: () => context.setLocale(
              isBangla ? const Locale('en') : const Locale('bn'),
            ),
            icon: Text(
              isBangla ? 'EN' : 'বাং',
              style: TextStyle(
                color: colors.ink,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'tooltip_theme'.tr(),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              size: 20,
            ),
          ),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: Column(
        children: [
          if (state.status == NoticesStatus.loaded)
            Align(
              alignment: Alignment.centerLeft,
              child: NoticeFilterBar(
                selectedFilter: state.selectedFilter,
                unreadCount: state.unreadCount,
                onSelected: notifier.setFilter,
              ),
            ),
          Expanded(child: _buildBody(context, state, notifier)),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NoticesState state,
    NoticesNotifier notifier,
  ) {
    final spacing = context.appSpacing;

    if (state.status == NoticesStatus.loading) {
      return const NoticeSkeletonList();
    }

    if (state.status == NoticesStatus.error) {
      return RefreshIndicator(
        onRefresh: () => notifier.loadNotices(showLoading: false),
        child: NoticeErrorView(onRetry: notifier.loadNotices),
      );
    }

    final notices = state.filteredNotices;
    if (notices.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => notifier.loadNotices(showLoading: false),
        child: NoticeEmptyView(
          filter: state.selectedFilter,
          hasAnyNotices: state.notices.isNotEmpty,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => notifier.loadNotices(showLoading: false),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          spacing.lg,
          spacing.sm,
          spacing.lg,
          spacing.xl,
        ),
        itemCount: notices.length,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (context, index) {
          final notice = notices[index];
          return NoticeCard(
            notice: notice,
            isExpanded: state.isExpanded(notice.id),
            onTap: () => _onTapNotice(context, notifier, notice),
            onSwipeToggleRead: () => _onSwipeNotice(context, notifier, notice),
          );
        },
      ),
    );
  }

  Future<void> _onTapNotice(
    BuildContext context,
    NoticesNotifier notifier,
    Notice notice,
  ) async {
    final ok = await notifier.toggleNotice(notice);
    if (!ok && context.mounted) {
      _showSnackbar(
        context,
        message: 'snackbar_mark_read_failed'.tr(),
        actionLabel: 'action_retry_upper'.tr(),
        onAction: () => _setRead(context, notifier, notice.id, isRead: true),
      );
    }
  }

  Future<void> _setRead(
    BuildContext context,
    NoticesNotifier notifier,
    String id, {
    required bool isRead,
  }) async {
    final ok = await notifier.setReadStatus(id, isRead: isRead);
    if (!ok && context.mounted) {
      _showSnackbar(
        context,
        message: isRead
            ? 'snackbar_mark_read_failed'.tr()
            : 'snackbar_mark_unread_failed'.tr(),
        actionLabel: 'action_retry_upper'.tr(),
        onAction: () => _setRead(context, notifier, id, isRead: isRead),
      );
    }
  }

  Future<void> _onSwipeNotice(
    BuildContext context,
    NoticesNotifier notifier,
    Notice notice,
  ) async {
    final markRead = !notice.isRead;
    final ok = await notifier.setReadStatus(notice.id, isRead: markRead);
    if (!context.mounted) return;

    if (!ok) {
      _showSnackbar(
        context,
        message: markRead
            ? 'snackbar_mark_read_failed'.tr()
            : 'snackbar_mark_unread_failed'.tr(),
        actionLabel: 'action_retry_upper'.tr(),
        onAction: () =>
            _setRead(context, notifier, notice.id, isRead: markRead),
      );
      return;
    }

    _showSnackbar(
      context,
      message: markRead
          ? 'snackbar_marked_read'.tr()
          : 'snackbar_marked_unread'.tr(),
      actionLabel: 'action_undo_upper'.tr(),
      onAction: () => notifier.setReadStatus(notice.id, isRead: !markRead),
    );
  }

  Future<void> _markAllRead(
    BuildContext context,
    NoticesNotifier notifier,
  ) async {
    final ok = await notifier.markAllAsRead();
    if (!ok && context.mounted) {
      _showSnackbar(
        context,
        message: 'snackbar_mark_all_failed'.tr(),
        actionLabel: 'action_retry_upper'.tr(),
        onAction: () => _markAllRead(context, notifier),
      );
    }
  }

  void _showSnackbar(
    BuildContext context, {
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }
}
