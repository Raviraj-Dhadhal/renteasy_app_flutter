import 'package:renteasy_app/utilities/popups/loaders.dart';
import 'package:url_launcher/url_launcher.dart';

class AppMapHelper {
  AppMapHelper._();

  /// Open Google Maps directly at the property's coordinates or search query
  static Future<void> openGoogleMaps({
    double? latitude,
    double? longitude,
    String? query,
  }) async {
    final String url;
    if (latitude != null && longitude != null) {
      url = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    } else if (query != null &&
        query.trim().isNotEmpty &&
        query != 'All' &&
        query != 'Filtered Properties') {
      url = 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent('PG near $query')}';
    } else {
      url = 'https://www.google.com/maps/search/?api=1&query=PG+near+me';
    }

    final uri = Uri.parse(url);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched) {
      AppLoaders.errorSnackBar(
        title: 'Maps Unavailable',
        message: 'Could not open Google Maps on this device.',
      );
    }
  }
}
