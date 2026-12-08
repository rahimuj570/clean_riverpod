import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_theme.dart';
import '../providers/notices_state.dart';

class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        padding: EdgeInsets.all(spacing.lg),
        itemCount: 5,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (_, _) {
          return Container(
            padding: EdgeInsets.all(spacing.md),
            decoration: BoxDecoration(
              color: colors.cardSurface,
              borderRadius: BorderRadius.circular(spacing.cardRadius),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Bone.square(
                  size: 44,
                  borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
                ),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Bone.text(words: 3),
                      SizedBox(height: spacing.sm),
                      const Bone.text(words: 2, fontSize: 12),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({
    super.key,
    required this.filter,
    required this.hasAnyNotices,
  });

  final NoticeFilter filter;
  final bool hasAnyNotices;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final String title;
    final String subtitle;
    final IconData icon;

    if (!hasAnyNotices) {
      title = 'empty_title'.tr();
      subtitle = 'empty_subtitle'.tr();
      icon = Icons.campaign_outlined;
    } else if (filter == NoticeFilter.unread) {
      title = 'empty_unread_title'.tr();
      subtitle = 'empty_unread_subtitle'.tr();
      icon = Icons.check_circle_outline_rounded;
    } else {
      title = 'empty_category_title'.tr();
      subtitle = 'empty_category_subtitle'.tr();
      icon = Icons.inbox_outlined;
    }

    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colors.primarySoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 34, color: colors.primary),
            ),
            SizedBox(height: spacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.sm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.mutedInk,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({
    super.key,
    required this.onRetry,
  });

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colors.errorSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 34,
                color: colors.error,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              'error_title'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.sm),
            Text(
              'error_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.mutedInk,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            SizedBox(height: spacing.xl),
            FilledButton(
              onPressed: onRetry,
              child: Text('action_retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
