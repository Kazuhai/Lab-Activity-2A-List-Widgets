import 'package:material_ui/material_ui.dart';

ImageProvider<Object>? imageProviderFor(String? source) {
  final path = source?.trim();
  if (path == null || path.isEmpty) {
    return null;
  }

  final uri = Uri.tryParse(path);
  if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
    return NetworkImage(path);
  }

  return AssetImage(path);
}
