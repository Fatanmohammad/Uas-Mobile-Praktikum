// lib/models/serp_maps_response.dart
class SerpMapsResponse {
  final List<MapLocation> localResults;

  SerpMapsResponse({required this.localResults});

  factory SerpMapsResponse.fromJson(Map<String, dynamic> json) {
    final rawList = json['local_results'] as List<dynamic>? ?? [];
    return SerpMapsResponse(
      localResults: rawList
          .map((item) => MapLocation.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class MapLocation {
  final String title;
  final String address;
  final double rating;
  final int reviews;
  final GpsCoordinates? gps;

  MapLocation({
    required this.title,
    required this.address,
    required this.rating,
    required this.reviews,
    this.gps,
  });

  factory MapLocation.fromJson(Map<String, dynamic> json) {
    GpsCoordinates? gps;

    // Coba ambil dari gps_coordinates
    if (json['gps_coordinates'] != null) {
      gps = GpsCoordinates.fromJson(
          json['gps_coordinates'] as Map<String, dynamic>);
    }
    // Coba ambil dari place_id_search atau koordinat langsung
    else if (json['latitude'] != null && json['longitude'] != null) {
      gps = GpsCoordinates(
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
      );
    }
    // Coba ambil dari thumbnail koordinat
    else if (json['gps'] != null) {
      final gpsList = json['gps'] as List<dynamic>?;
      if (gpsList != null && gpsList.length >= 2) {
        gps = GpsCoordinates(
          latitude: (gpsList[0] as num).toDouble(),
          longitude: (gpsList[1] as num).toDouble(),
        );
      }
    }

    return MapLocation(
      title: json['title'] as String? ?? '',
      address: json['address'] as String? ?? 'Alamat tidak tersedia',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: (json['reviews'] as num?)?.toInt() ?? 0,
      gps: gps,
    );
  }
}

class GpsCoordinates {
  final double latitude;
  final double longitude;

  GpsCoordinates({required this.latitude, required this.longitude});

  factory GpsCoordinates.fromJson(Map<String, dynamic> json) {
    return GpsCoordinates(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
