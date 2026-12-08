import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.primarySoft,
    required this.ink,
    required this.mutedInk,
    required this.error,
    required this.errorSoft,
    required this.scaffoldBackground,
    required this.cardSurface,
    required this.unreadCardSurface,
    required this.border,
    required this.unreadBorder,
    required this.iconContainerUnread,
    required this.iconContainerRead,
    required this.snackbarSurface,
    required this.snackbarForeground,
    required this.skeletonBase,
  });

  final Color primary;
  final Color primarySoft;
  final Color ink;
  final Color mutedInk;
  final Color error;
  final Color errorSoft;
  final Color scaffoldBackground;
  final Color cardSurface;
  final Color unreadCardSurface;
  final Color border;
  final Color unreadBorder;
  final Color iconContainerUnread;
  final Color iconContainerRead;
  final Color snackbarSurface;
  final Color snackbarForeground;
  final Color skeletonBase;

  static const light = AppColors(
    primary: Color(0xFF0891B2),
    primarySoft: Color(0xFFE6F6FA),
    ink: Color(0xFF0F2530),
    mutedInk: Color(0xFF6B7C85),
    error: Color(0xFFE5484D),
    errorSoft: Color(0xFFFDECEC),
    scaffoldBackground: Color(0xFFF7FAFC),
    cardSurface: Color(0xFFFFFFFF),
    unreadCardSurface: Color(0xFFFFFFFF),
    border: Color(0xFFE2EBEF),
    unreadBorder: Color(0xFFB5E3EE),
    iconContainerUnread: Color(0xFFE6F6FA),
    iconContainerRead: Color(0xFFF1F5F7),
    snackbarSurface: Color(0xFF0F2530),
    snackbarForeground: Color(0xFFFFFFFF),
    skeletonBase: Color(0xFFE1E8EC),
  );

  static const dark = AppColors(
    primary: Color(0xFF22B8CF),
    primarySoft: Color(0xFF10323E),
    ink: Color(0xFFEBF4F7),
    mutedInk: Color(0xFF8FA5B0),
    error: Color(0xFFF06569),
    errorSoft: Color(0xFF3A1D20),
    scaffoldBackground: Color(0xFF0B161C),
    cardSurface: Color(0xFF12212A),
    unreadCardSurface: Color(0xFF152A35),
    border: Color(0xFF1E3440),
    unreadBorder: Color(0xFF1E5668),
    iconContainerUnread: Color(0xFF10323E),
    iconContainerRead: Color(0xFF1A2C36),
    snackbarSurface: Color(0xFFEBF4F7),
    snackbarForeground: Color(0xFF0F2530),
    skeletonBase: Color(0xFF1E323D),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? primarySoft,
    Color? ink,
    Color? mutedInk,
    Color? error,
    Color? errorSoft,
    Color? scaffoldBackground,
    Color? cardSurface,
    Color? unreadCardSurface,
    Color? border,
    Color? unreadBorder,
    Color? iconContainerUnread,
    Color? iconContainerRead,
    Color? snackbarSurface,
    Color? snackbarForeground,
    Color? skeletonBase,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      ink: ink ?? this.ink,
      mutedInk: mutedInk ?? this.mutedInk,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      cardSurface: cardSurface ?? this.cardSurface,
      unreadCardSurface: unreadCardSurface ?? this.unreadCardSurface,
      border: border ?? this.border,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      iconContainerUnread: iconContainerUnread ?? this.iconContainerUnread,
      iconContainerRead: iconContainerRead ?? this.iconContainerRead,
      snackbarSurface: snackbarSurface ?? this.snackbarSurface,
      snackbarForeground: snackbarForeground ?? this.snackbarForeground,
      skeletonBase: skeletonBase ?? this.skeletonBase,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return t < 0.5 ? this : other;
  }
}
