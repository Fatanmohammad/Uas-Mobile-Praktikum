// lib/services/supabase_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/vape_item.dart';

class SupabaseService {
  static const String _url = 'https://pctcpdyxyhkaobeikhcd.supabase.co';
  static const String _anonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBjdGNwZHl4eWhrYW9iZWlraGNkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzNTgwNDEsImV4cCI6MjA5MzkzNDA0MX0.dNNIOfHK9uaZMA8V50w-4A3GcXo2ZaN9FP8E0WyOTHg';

  static Future<void> initialize() async {
    await Supabase.initialize(url: _url, anonKey: _anonKey);
  }

  static SupabaseClient get client => Supabase.instance.client;

  // ======================== AUTH ========================

  static Future<AuthResponse> register(String email, String password) async {
    return await client.auth.signUp(email: email, password: password);
  }

  static Future<AuthResponse> login(String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> logout() async {
    await client.auth.signOut();
  }

  static User? get currentUser => client.auth.currentUser;

  static bool get isLoggedIn => currentUser != null;

  // ======================== JOURNALS ========================

  static Future<List<VapeItem>> getJournalsByCategory(String category) async {
    final response = await client
        .from('journals')
        .select()
        .eq('category', category)
        .order('id');

    return (response as List)
        .map((map) => VapeItem.fromMap(map as Map<String, dynamic>))
        .toList();
  }
}
