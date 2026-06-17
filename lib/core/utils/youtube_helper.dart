class YoutubeHelper {
  YoutubeHelper._();

  // ─── EXTRACTION DE L'ID YOUTUBE DEPUIS N'IMPORTE QUELLE URL ──
  static String? extractVideoId(String? url) {
    if (url == null || url.isEmpty) return null;

    // Format: https://www.youtube.com/watch?v=XXXXXXXXXXX (avec ou sans paramètres après)
    RegExp regExp1 = RegExp(
      r'youtube\.com/watch\?.*v=([a-zA-Z0-9_-]{11})',
    );

    // Format: https://youtu.be/XXXXXXXXXXX
    RegExp regExp2 = RegExp(
      r'youtu\.be/([a-zA-Z0-9_-]{11})',
    );

    // Format: https://www.youtube.com/live/XXXXXXXXXXX
    RegExp regExp3 = RegExp(
      r'youtube\.com/live/([a-zA-Z0-9_-]{11})',
    );

    final match1 = regExp1.firstMatch(url);
    if (match1 != null) return match1.group(1);

    final match2 = regExp2.firstMatch(url);
    if (match2 != null) return match2.group(1);

    final match3 = regExp3.firstMatch(url);
    if (match3 != null) return match3.group(1);

    // Si l'URL ne correspond à aucun format connu,
    // on suppose que c'est déjà juste l'ID
    if (RegExp(r'^[a-zA-Z0-9_-]{11}$').hasMatch(url)) {
      return url;
    }

    return null;
  }

  // ─── GÉNÉRATION DE L'URL DE MINIATURE YOUTUBE ─────────
  static String getThumbnailUrl(String videoId) {
    return 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
  }
}