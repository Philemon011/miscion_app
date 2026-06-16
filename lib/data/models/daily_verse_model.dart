class DailyVerseModel {
  final String id;
  final String verseText;
  final String reference;
  final DateTime verseDate;

  DailyVerseModel({
    required this.id,
    required this.verseText,
    required this.reference,
    required this.verseDate,
  });

  // ─── DEPUIS JSON (Supabase ou cache) ──────────────────
  factory DailyVerseModel.fromJson(Map<String, dynamic> json) {
    return DailyVerseModel(
      id: json['id'] ?? '',
      verseText: json['verse_text'] ?? '',
      reference: json['reference'] ?? '',
      verseDate: DateTime.parse(json['verse_date']),
    );
  }

  // ─── VERS JSON (pour le cache Hive) ───────────────────
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'verse_text': verseText,
      'reference': reference,
      'verse_date': verseDate.toIso8601String(),
    };
  }
}