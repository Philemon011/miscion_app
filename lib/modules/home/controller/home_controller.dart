import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/models/announcement_model.dart';
import '../../../data/models/daily_verse_model.dart';
import '../../../data/models/sermon_model.dart';
import '../../../data/repositories/home_repository.dart';

class HomeController extends GetxController {
  final HomeRepository _homeRepository = HomeRepository();

  // ─── ÉTATS OBSERVABLES ────────────────────────────────
  final RxBool isLoading = true.obs;
  final Rx<DailyVerseModel?> dailyVerse = Rx<DailyVerseModel?>(null);
  final RxList<AnnouncementModel> announcements = <AnnouncementModel>[].obs;
  final RxList<SermonModel> recentSermons = <SermonModel>[].obs;
  final RxBool isLiveActive = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  // ─── NOM DE L'UTILISATEUR CONNECTÉ ────────────────────


  // ─── CHARGEMENT DE TOUTES LES DONNÉES ─────────────────
  Future<void> loadHomeData() async {
    isLoading.value = true;

    final results = await Future.wait([
      _homeRepository.getDailyVerse(),
      _homeRepository.getAnnouncements(),
      _homeRepository.getRecentSermons(),
      _homeRepository.isLiveActive(),
    ]);

    dailyVerse.value = results[0] as DailyVerseModel?;
    announcements.value = results[1] as List<AnnouncementModel>;
    recentSermons.value = results[2] as List<SermonModel>;
    isLiveActive.value = results[3] as bool;

    isLoading.value = false;
  }

  // ─── RAFRAÎCHIR (pull to refresh) ──────────────────────
  Future<void> refreshHomeData() async {
    await loadHomeData();
  }
}