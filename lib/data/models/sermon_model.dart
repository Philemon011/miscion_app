class SermonModel {
  final String id;
  final String title;
  final String? preacher;
  final String? youtubeUrl;
  final String? thumbnailUrl;
  final DateTime? preachedAt;

  SermonModel({
    required this.id,
    required this.title,
    this.preacher,
    this.youtubeUrl,
    this.thumbnailUrl,
    this.preachedAt,
  });

  factory SermonModel.fromJson(Map<String, dynamic> json) {
    return SermonModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      preacher: json['preacher'],
      youtubeUrl: json['youtube_url'],
      thumbnailUrl: json['thumbnail_url'],
      preachedAt: json['preached_at'] != null
          ? DateTime.parse(json['preached_at'])
          : null,
    );
  }
}