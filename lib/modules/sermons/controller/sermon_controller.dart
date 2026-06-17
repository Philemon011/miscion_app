import 'package:get/get.dart';
import '../../../data/models/sermon_model.dart';
import '../../../data/repositories/live_sermon_repository.dart';

class SermonController extends GetxController {
  final LiveSermonRepository _repository = LiveSermonRepository();

  final RxBool isLoading = true.obs;
  final RxBool isLoadingMore = false.obs;
  final RxList<SermonModel> sermons = <SermonModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool hasMore = true.obs;

  int _currentPage = 0;
  static const int _pageSize = 10;

  @override
  void onInit() {
    super.onInit();
    loadSermons();
  }

  // ─── CHARGEMENT INITIAL ────────────────────────────────
  Future<void> loadSermons() async {
    isLoading.value = true;
    _currentPage = 0;

    final result = await _repository.getSermons(
      page: _currentPage,
      limit: _pageSize,
      searchQuery: searchQuery.value,
    );

    sermons.value = result;
    hasMore.value = result.length == _pageSize;
    isLoading.value = false;
  }

  // ─── CHARGER PLUS (pagination scroll infini) ───────────
  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;

    isLoadingMore.value = true;
    _currentPage++;

    final result = await _repository.getSermons(
      page: _currentPage,
      limit: _pageSize,
      searchQuery: searchQuery.value,
    );

    sermons.addAll(result);
    hasMore.value = result.length == _pageSize;
    isLoadingMore.value = false;
  }

  // ─── RECHERCHE ──────────────────────────────────────────
  void search(String query) {
    searchQuery.value = query;
    loadSermons();
  }

  // ─── RAFRAÎCHIR ─────────────────────────────────────────
  Future<void> refreshSermons() async {
    await loadSermons();
  }
}