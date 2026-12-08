import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

class NoticeModel {
  const NoticeModel({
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
  final String category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final String publishedAt;
  final bool isRead;
  final String? attachmentUrl;
  final String? attachmentLabelEn;
  final String? attachmentLabelBn;

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id'] as String,
      category: json['category'] as String? ?? 'general',
      titleEn: json['title_en'] as String? ?? '',
      titleBn: json['title_bn'] as String? ?? '',
      bodyEn: json['body_en'] as String? ?? '',
      bodyBn: json['body_bn'] as String? ?? '',
      publishedAt: json['published_at'] as String? ?? '',
      isRead: json['is_read'] as bool? ?? false,
      attachmentUrl: json['attachment_url'] as String?,
      attachmentLabelEn: json['attachment_label_en'] as String?,
      attachmentLabelBn: json['attachment_label_bn'] as String?,
    );
  }

  Notice toEntity() {
    return Notice(
      id: id,
      category: NoticeCategory.fromString(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead,
      attachmentUrl: attachmentUrl,
      attachmentLabelEn: attachmentLabelEn,
      attachmentLabelBn: attachmentLabelBn,
    );
  }
}
