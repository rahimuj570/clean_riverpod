import 'notice_category.dart';

class Notice {
  const Notice({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
    this.attachmentUrl,
    this.attachmentLabelEn,
    this.attachmentLabelBn,
  });

  final String id;
  final NoticeCategory category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final String publishedAt;
  final bool isRead;
  final String? attachmentUrl;
  final String? attachmentLabelEn;
  final String? attachmentLabelBn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;

  String titleFor(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String bodyFor(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;

  String attachmentLabelFor(String languageCode) {
    final label = languageCode == 'bn' ? attachmentLabelBn : attachmentLabelEn;
    return label ?? attachmentUrl ?? '';
  }

  Notice copyWith({
    String? id,
    NoticeCategory? category,
    String? titleEn,
    String? titleBn,
    String? bodyEn,
    String? bodyBn,
    String? publishedAt,
    bool? isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) {
    return Notice(
      id: id ?? this.id,
      category: category ?? this.category,
      titleEn: titleEn ?? this.titleEn,
      titleBn: titleBn ?? this.titleBn,
      bodyEn: bodyEn ?? this.bodyEn,
      bodyBn: bodyBn ?? this.bodyBn,
      publishedAt: publishedAt ?? this.publishedAt,
      isRead: isRead ?? this.isRead,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      attachmentLabelEn: attachmentLabelEn ?? this.attachmentLabelEn,
      attachmentLabelBn: attachmentLabelBn ?? this.attachmentLabelBn,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Notice &&
        other.id == id &&
        other.category == category &&
        other.titleEn == titleEn &&
        other.titleBn == titleBn &&
        other.bodyEn == bodyEn &&
        other.bodyBn == bodyBn &&
        other.publishedAt == publishedAt &&
        other.isRead == isRead &&
        other.attachmentUrl == attachmentUrl &&
        other.attachmentLabelEn == attachmentLabelEn &&
        other.attachmentLabelBn == attachmentLabelBn;
  }

  @override
  int get hashCode => Object.hash(
    id,
    category,
    titleEn,
    titleBn,
    bodyEn,
    bodyBn,
    publishedAt,
    isRead,
    attachmentUrl,
    attachmentLabelEn,
    attachmentLabelBn,
  );
}
