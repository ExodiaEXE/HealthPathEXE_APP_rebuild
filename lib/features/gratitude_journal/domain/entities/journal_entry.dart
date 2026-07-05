enum JournalInputType { text, image, audio }

class JournalEntry {
  final String id;
  final String prompt;
  final JournalInputType inputType;
  final String title;          // ✨ THÊM TRƯỜNG NÀY: Tiêu đề cho ảnh/audio
  final String textContent;
  final String? mediaPath;
  final String? stickerAsset;
  final DateTime createdAt;

  const JournalEntry({
    required this.id,
    required this.prompt,
    required this.inputType,
    required this.title,       // ✨ Thêm vào constructor
    required this.textContent,
    this.mediaPath,
    this.stickerAsset,
    required this.createdAt,
  });
}