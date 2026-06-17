import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/live_stream_model.dart';
import '../models/sermon_model.dart';

class LiveSermonRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  // ─── LIVE ACTIF (DÉTAIL COMPLET) ──────────────────────
  Future<LiveStreamModel?> getActiveLive() async {
    try {
      final response = await _supabase
          .from('live_streams')
          .select()
          .eq('is_active', true)
          .order('started_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response != null) {
        return LiveStreamModel.fromJson(response);
      }
    } catch (e) {
      // Pas de connexion ou aucun live actif
    }
    return null;
  }

  // ─── LISTE DES SERMONS AVEC PAGINATION ────────────────
  Future<List<SermonModel>> getSermons({
    int page = 0,
    int limit = 10,
    String? searchQuery,
  }) async {
    try {
      var query = _supabase.from('sermons').select();

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.or(
          'title.ilike.%$searchQuery%,preacher.ilike.%$searchQuery%',
        );
      }

      final response = await query
          .order('preached_at', ascending: false)
          .range(page * limit, (page * limit) + limit - 1);

      return (response as List)
          .map((json) => SermonModel.fromJson(json))
          .toList();
    } catch (e) {
      return [];
    }
  }

  // ─── DÉTAIL D'UN SERMON ────────────────────────────────
  Future<SermonModel?> getSermonById(String id) async {
    try {
      final response = await _supabase
          .from('sermons')
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response != null) {
        return SermonModel.fromJson(response);
      }
    } catch (e) {
      // Erreur réseau
    }
    return null;
  }
}