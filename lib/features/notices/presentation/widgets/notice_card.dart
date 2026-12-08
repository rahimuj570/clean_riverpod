import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    return Semantics(
      label: isUnread
          ? 'semantics_unread_notice'.tr()
          : 'semantics_read_notice'.tr(),
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) async {
          onSwipeToggleRead();
          // Return false so the card stays in the list and only toggles read state.
          return false;
        },
        background: Container(
          alignment: Alignment.centerRight,
          padding: EdgeInsets.symmetric(horizontal: spacing.lg),
          decoration: BoxDecoration(
            color: isUnread ? colors.primary : colors.mutedInk,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isUnread
                    ? Icons.mark_email_read_outlined
                    : Icons.mark_email_unread_outlined,
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: spacing.sm),
              Text(
                isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        child: Material(
          color: isUnread ? colors.unreadCardSurface : colors.cardSurface,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: Container(
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(spacing.cardRadius),
                border: Border.all(
                  color: isUnread ? colors.unreadBorder : colors.border,
                  width: isUnread ? 1.2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryIconBox(
                        category: notice.category,
                        isUnread: isUnread,
                      ),
                      SizedBox(width: spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.titleFor(langCode),
                              style: TextStyle(
                                color: isUnread ? colors.ink : colors.mutedInk,
                                fontSize: 15,
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                height: 1.3,
                              ),
                            ),
                            SizedBox(height: spacing.xs),
                            Text(
                              '${notice.publishedAt} · ${notice.category.translationKey.tr()}',
                              style: TextStyle(
                                color: colors.mutedInk,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: spacing.sm),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (isUnread) _UnreadNewBadge(),
                          SizedBox(height: spacing.xs),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: colors.mutedInk,
                          ),
                        ],
                      ),
                    ],
                  ),
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: Padding(
                      padding: EdgeInsets.only(top: spacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(height: 1, color: colors.border),
                          SizedBox(height: spacing.md),
                          Text(
                            notice.bodyFor(langCode),
                            style: TextStyle(
                              color: colors.ink,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                          if (notice.hasAttachment) ...[
                            SizedBox(height: spacing.md),
                            _AttachmentChip(
                              label: notice.attachmentLabelFor(langCode),
                              url: notice.attachmentUrl!,
                            ),
                          ],
                        ],
                      ),
                    ),
                    crossFadeState: isExpanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 200),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final icon = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.article_outlined,
    };

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isUnread ? colors.iconContainerUnread : colors.iconContainerRead,
        borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
      ),
      child: Icon(
        icon,
        size: 22,
        color: isUnread ? colors.primary : colors.mutedInk,
      ),
    );
  }
}

class _UnreadNewBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: 3),
      decoration: BoxDecoration(
        color: colors.primarySoft,
        borderRadius: BorderRadius.circular(spacing.chipRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: colors.primary,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: spacing.xs),
          Text(
            'badge_new'.tr(),
            style: TextStyle(
              color: colors.primary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.label, required this.url});

  final String label;
  final String url;

  Future<void> _openUrl(BuildContext context) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('snackbar_link_failed'.tr())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return ActionChip(
      avatar: Icon(Icons.attach_file_rounded, size: 16, color: colors.primary),
      label: Text(
        label,
        style: TextStyle(
          color: colors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: colors.primarySoft,
      side: BorderSide(color: colors.unreadBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.chipRadius),
      ),
      onPressed: () => _openUrl(context),
    );
  }
}
