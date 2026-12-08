import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../providers/notices_state.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.lg,
        vertical: spacing.sm,
      ),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          _FilterChipItem(
            label: 'filter_all'.tr(),
            selected: selectedFilter == NoticeFilter.all,
            onTap: () => onSelected(NoticeFilter.all),
          ),
          _FilterChipItem(
            label: 'filter_unread'.tr(),
            badgeCount: unreadCount,
            selected: selectedFilter == NoticeFilter.unread,
            onTap: () => onSelected(NoticeFilter.unread),
          ),
          _FilterChipItem(
            label: 'category_exams'.tr(),
            selected: selectedFilter == NoticeFilter.exams,
            onTap: () => onSelected(NoticeFilter.exams),
          ),
          _FilterChipItem(
            label: 'category_classes'.tr(),
            selected: selectedFilter == NoticeFilter.classes,
            onTap: () => onSelected(NoticeFilter.classes),
          ),
          _FilterChipItem(
            label: 'category_general'.tr(),
            selected: selectedFilter == NoticeFilter.general,
            onTap: () => onSelected(NoticeFilter.general),
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(spacing.chipRadius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.cardSurface,
          borderRadius: BorderRadius.circular(spacing.chipRadius),
          border: Border.all(
            color: selected ? colors.primary : colors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : colors.ink,
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (badgeCount != null && badgeCount! > 0) ...[
              SizedBox(width: spacing.xs + 2),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.xs + 2,
                  vertical: 1,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.25)
                      : colors.primarySoft,
                  borderRadius: BorderRadius.circular(spacing.chipRadius),
                ),
                child: Text(
                  '$badgeCount',
                  style: TextStyle(
                    color: selected ? Colors.white : colors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
