enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromString(String value) {
    return switch (value.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }

  String get translationKey {
    return switch (this) {
      NoticeCategory.exams => 'category_exams',
      NoticeCategory.classes => 'category_classes',
      NoticeCategory.general => 'category_general',
    };
  }
}
