import 'package:get/get.dart';
import '../../../core/utils/youtube_helper.dart';
import '../../../data/models/live_stream_model.dart';
import '../../../data/repositories/live_sermon_repository.dart';

class LiveController extends GetxController {
  final LiveSermonRepository _repository = LiveSermonRepository();

  final RxBool isLoading = true.obs;
  final Rx<LiveStreamModel?> activeLive = Rx<LiveStreamModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadActiveLive();
  }

  bool get hasLiveActive => activeLive.value != null;

  String? get videoId {
    if (activeLive.value == null) return null;

    // Priorité à l'ID déjà stocké, sinon on extrait depuis l'URL
    final storedId = activeLive.value!.youtubeLiveId;
    return YoutubeHelper.extractVideoId(storedId);
  }

  // ─── CHARGEMENT DU LIVE ACTIF ──────────────────────────
  Future<void> loadActiveLive() async {
    isLoading.value = true;
    activeLive.value = await _repository.getActiveLive();
    isLoading.value = false;
  }

  // ─── RAFRAÎCHIR ─────────────────────────────────────────
  Future<void> refreshLive() async {
    await loadActiveLive();
  }
}