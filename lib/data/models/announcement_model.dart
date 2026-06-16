class AnnouncementModel {
  final String id;
  final String title;
  final String body;
  final String imageUrl;
  final bool isPinned;
  final DateTime publishedAt;

  AnnouncementModel({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.isPinned,
    required this.publishedAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      imageUrl: json['image_url'] ?? '',
      isPinned: json['is_pinned'] ?? false,
      publishedAt: DateTime.parse(json['published_at']),
    );
  }
}