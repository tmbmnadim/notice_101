import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Reads the translation JSON straight from disk.
///
/// With the default asset-bundle loader, the second widget test that uses the
/// same locale never gets its translations and renders an empty app. Reading
/// the files directly avoids that.
class FileAssetLoader extends AssetLoader {
  const FileAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    final file = File(
      '$path/${locale.toStringWithSeparator(separator: '-')}.json',
    );
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }
}
