import 'dart:convert';

import 'package:flutter/services.dart';

import 'notice_local_datasource.dart';

/// Simple fake API that loads notices from `assets/data/notices.json`,
/// keeps read flags in memory, and supports one-shot debug failure switches.
class MockNoticeApi {
  MockNoticeApi({
    required NoticeLocalDataSource localDataSource,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 350),
  }) : _localDataSource = localDataSource;

  final NoticeLocalDataSource _localDataSource;
  final Duration loadDelay;
  final Duration saveDelay;

  // One-shot debug switches (reset automatically after firing once).
  bool failNextLoad = false;
  bool failNextSave = false;
  bool emptyNextLoad = false;

  // In-memory cache of notices so the next GET returns updated read flags.
  List<Map<String, dynamic>>? _notices;

  Future<void> _loadFromAssetIfNeeded() async {
    if (_notices != null) return;

    final jsonString = await rootBundle.loadString('assets/data/notices.json');
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    final rawList = decoded['notices'] as List<dynamic>;
    final savedReadIds = _localDataSource.getSavedReadIds();

    _notices = rawList.map((item) {
      final map = Map<String, dynamic>.from(item as Map<String, dynamic>);
      // If user has saved read state before, apply it on startup.
      if (savedReadIds != null) {
        map['is_read'] = savedReadIds.contains(map['id']);
      }
      return map;
    }).toList();
  }

  /// GET /notices (or GET /notices?filter=unread)
  Future<List<Map<String, dynamic>>> getNotices({bool unreadOnly = false}) async {
    await Future<void>.delayed(loadDelay);

    if (failNextLoad) {
      failNextLoad = false;
      throw Exception('Failed to load notices');
    }

    if (emptyNextLoad) {
      emptyNextLoad = false;
      return [];
    }

    await _loadFromAssetIfNeeded();

    // To test the Empty State manually, return [] here.
    final list = _notices!;
    if (unreadOnly) {
      return list.where((item) => item['is_read'] == false).toList();
    }
    return list;
  }

  /// POST /notices/{id}/read or /unread
  Future<void> setReadStatus(String id, {required bool isRead}) async {
    await Future<void>.delayed(saveDelay);

    if (failNextSave) {
      failNextSave = false;
      throw Exception('Failed to update notice');
    }

    await _loadFromAssetIfNeeded();

    for (final notice in _notices!) {
      if (notice['id'] == id) {
        notice['is_read'] = isRead;
        break;
      }
    }

    await _persistReadIds();
  }

  /// POST /notices/read-all
  Future<int> markAllAsRead() async {
    await Future<void>.delayed(saveDelay);

    if (failNextSave) {
      failNextSave = false;
      throw Exception('Failed to mark all as read');
    }

    await _loadFromAssetIfNeeded();

    var updatedCount = 0;
    for (final notice in _notices!) {
      if (notice['is_read'] == false) {
        notice['is_read'] = true;
        updatedCount++;
      }
    }

    await _persistReadIds();
    return updatedCount;
  }

  Future<void> reset() async {
    await _localDataSource.clear();
    _notices = null;
  }

  Future<void> _persistReadIds() async {
    final readIds = _notices!
        .where((item) => item['is_read'] == true)
        .map((item) => item['id'] as String)
        .toList();
    await _localDataSource.saveReadIds(readIds);
  }
}
