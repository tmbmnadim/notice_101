import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class MockNoticeAdapter implements HttpClientAdapter {
  List<Map<String, dynamic>>? _notices;

  Future<List<Map<String, dynamic>>> _loadNotices() async {
    if (_notices != null) return _notices!;

    final decoded = jsonDecode(
      await rootBundle.loadString('assets/notices.json'),
    );
    log('After Notice Load', name: 'DEBUG');
    final rawNotices = decoded is List ? decoded : (decoded as Map)['notices'];
    _notices = (rawNotices as List)
        .map((notice) => Map<String, dynamic>.from(notice as Map))
        .toList();
    return _notices!;
  }

  ResponseBody _jsonResponse(Object data, int statusCode) {
    return ResponseBody.fromString(
      jsonEncode(data),
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? body,
    Future<void>? cancel,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    log('After Delay', name: 'DEBUG');

    if (options.method == 'GET' && options.path == '/notices') {
      final notices = await _loadNotices();
      final queryFilter = options.queryParameters['filter'] ?? 'all';

      List<Map<String, dynamic>> filteredNotices = [];
      switch (queryFilter) {
        case 'unread':
          filteredNotices = notices
              .where((notice) => notice['is_read'] == false)
              .toList();
          break;
        case 'all':
          filteredNotices = notices;
          break;
        case '':
          filteredNotices = notices;
          break;
        default:
          filteredNotices = notices
              .where((notice) => notice['category'] == queryFilter)
              .toList();
      }

      log('Before JSON Response', name: 'DEBUG');
      return _jsonResponse({
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': filteredNotices,
      }, 200);
    }
    log('After Notice Fetch', name: 'DEBUG');

    if (options.method == 'POST' && options.path == '/notices/read-all') {
      final notices = await _loadNotices();
      var updated = 0;
      for (final notice in notices) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updated++;
        }
      }
      log('Is Notices Empty: ${_notices?.isEmpty}', name: 'DEBUG');
      return _jsonResponse({'updated': updated}, 200);
    }

    if (options.method == 'POST') {
      switch (options.path.split('/')) {
        case ['', 'notices', final rawId, 'read'] when rawId.isNotEmpty:
          final id = Uri.decodeComponent(rawId);
          final notices = await _loadNotices();
          for (final notice in notices) {
            if (notice['id'].toString() == id) {
              notice['is_read'] = true;
              return _jsonResponse({'id': notice['id'], 'is_read': true}, 200);
            }
          }
          break;
      }
    }

    return _jsonResponse({}, 404);
  }

  @override
  void close({bool force = false}) {}
}

final dio = Dio(BaseOptions(baseUrl: 'https://mock.local'))
  ..httpClientAdapter = MockNoticeAdapter();
