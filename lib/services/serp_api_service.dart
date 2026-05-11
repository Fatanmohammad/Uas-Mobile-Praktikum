// lib/services/serp_api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/serp_maps_response.dart';

class SerpApiService {
  static const String _edgeFunctionUrl =
      'https://pctcpdyxyhkaobeikhcd.supabase.co/functions/v1/serp-proxy';
  static const String _anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBjdGNwZHl4eWhrYW9iZWlraGNkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzNTgwNDEsImV4cCI6MjA5MzkzNDA0MX0.dNNIOfHK9uaZMA8V50w-4A3GcXo2ZaN9FP8E0WyOTHg';

  Future<SerpMapsResponse> searchVapeStores({
    String query = 'Toko Vape Palu',
    // Titik pusat pencarian diubah ke koordinat Essence Vape Tondo 2
    String location = '@-0.8493564,119.9048110,14z',
  }) async {
    final response = await http.post(
      Uri.parse(_edgeFunctionUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_anonKey',
      },
      body: jsonEncode({'query': query, 'location': location}),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      print('SerpAPI keys: ${json.keys.toList()}');
      return SerpMapsResponse.fromJson(json);
    } else {
      print('SerpAPI error: ${response.statusCode} - ${response.body}');
      throw Exception('Gagal mengambil data: ${response.statusCode}');
    }
  }
}