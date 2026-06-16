import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/daily_verse_model.dart';
import '../models/announcement_model.dart';
import '../models/sermon_model.dart';

class HomeRepository {
  final SupabaseClient _supabase = Supabase.instance.client;
  final Box _cache = Hive.box('app_cache');

  static const String _verseCacheKey = 'daily_verse';
  static const String _verseDateCacheKey = 'daily_verse_date';

  // ─── VERSET DU JOUR ───────────────────────────────────
  Future<DailyVerseModel?> getDailyVerse() async {
    final today = DateTime.now();
    final todayString =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    try {
      // Tente de récupérer depuis Supabase
      final response = await _supabase
          .from('daily_verses')
          .select()
          .eq('verse_date', todayString)
          .maybeSingle();

      if (response != null) {
        final verse = DailyVerseModel.fromJson(response);

        // Sauvegarde en cache local pour le mode offline
        await _cache.put(_verseCacheKey, verse.toJson());
        await _cache.put(_verseDateCacheKey, todayString);

        return verse;
      }
    } catch (e) {
      // Pas de connexion ou erreur réseau → on bascule sur le cache
    }

    // Fallback : récupère depuis le cache local
    return _getCachedVerse();
  }

  // ─── RÉCUPÉRATION DEPUIS LE CACHE ─────────────────────
  DailyVerseModel? _getCachedVerse() {
    final cachedData = _cache.get(_verseCacheKey);
    if (cachedData != null) {
      return DailyVerseModel.fromJson(Map<String, dynamic>.from(cachedData));
    }
    return null;
  }

  // ─── ANNONCES (3 dernières, épinglées en premier) ─────
  Future<List<AnnouncementModel>> getAnnouncements() async {
    try {
      final response = await _supabase
          .from('announcements')
          .select()
          .order('is_pinned', ascending: false)
          .order('published_at', ascending: false)
          .limit(3);

      final announcements = (response as List)
          .map((json) => AnnouncementModel.fromJson(json))
          .toList();

      await _cache.put('announcements', response);
      return announcements;
    } catch (e) {
      final cached = _cache.get('announcements');
      if (cached != null) {
        return (cached as List)
            .map((json) =>
                AnnouncementModel.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
    }
    return [];
  }

  // ─── SERMONS RÉCENTS (3 derniers) ─────────────────────
  Future<List<SermonModel>> getRecentSermons() async {
    try {
      final response = await _supabase
          .from('sermons')
          .select()
          .order('preached_at', ascending: false)
          .limit(3);

      final sermons = (response as List)
          .map((json) => SermonModel.fromJson(json))
          .toList();

      await _cache.put('recent_sermons', response);
      return sermons;
    } catch (e) {
      // Pas de connexion → fallback cache
      final cached = _cache.get('recent_sermons');
      if (cached != null) {
        return (cached as List)
            .map((json) =>
                SermonModel.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
    }
    return [];
  }

  // ─── LIVE ACTIF ───────────────────────────────────────
  Future<bool> isLiveActive() async {
    try {
      final response = await _supabase
          .from('live_streams')
          .select('is_active')
          .eq('is_active', true)
          .limit(1)
          .maybeSingle();

      return response != null;
    } catch (e) {
      return false;
    }
  }
}