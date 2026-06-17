class LiveStreamModel {
  final String id;
  final String? youtubeLiveId;
  final String? title;
  final bool isActive;
  final DateTime? startedAt;

  LiveStreamModel({
    required this.id,
    this.youtubeLiveId,
    this.title,
    required this.isActive,
    this.startedAt,
  });

  factory LiveStreamModel.fromJson(Map<String, dynamic> json) {
    return LiveStreamModel(
      id: json['id'] ?? '',
      youtubeLiveId: json['youtube_live_id'],
      title: json['title'],
      isActive: json['is_active'] ?? false,
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'])
          : null,
    );
  }
}