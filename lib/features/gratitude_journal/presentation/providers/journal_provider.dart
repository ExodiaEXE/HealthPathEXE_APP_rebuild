import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart'; // <--- Thêm import
import 'package:record/record.dart';             // <--- Thêm import
import 'package:path_provider/path_provider.dart'; // <--- Thêm import
import '../../domain/entities/journal_entry.dart';

class JournalFormState {
  final String currentPrompt;
  final JournalInputType selectedType;
  final String title; // ✨ THÊM BIẾN TITLE
  final String text;
  final String? mediaPath;
  final String? stickerAsset;
  final bool isRecording;

  JournalFormState({
    required this.currentPrompt,
    this.selectedType = JournalInputType.text,
    this.title = '', // Mặc định là chuỗi rỗng
    this.text = '',
    this.mediaPath,
    this.stickerAsset,
    this.isRecording = false,
  });

  JournalFormState copyWith({
    String? currentPrompt,
    JournalInputType? selectedType,
    String? title,
    String? text,
    String? mediaPath,
    String? stickerAsset,
    bool? isRecording,
  }) {
    return JournalFormState(
      currentPrompt: currentPrompt ?? this.currentPrompt,
      selectedType: selectedType ?? this.selectedType,
      title: title ?? this.title,
      text: text ?? this.text,
      mediaPath: mediaPath ?? this.mediaPath,
      isRecording: isRecording ?? this.isRecording,
    );
  }
}

// 📌 NÂNG CẤP: Biến đổi lớp này thành một Form Controller thực thụ
// --- TẬP TIN: lib/features/gratitude_journal/presentation/providers/journal_provider.dart ---

class JournalFormNotifier extends StateNotifier<JournalFormState> {
  JournalFormNotifier(super.state);

  final ImagePicker _picker = ImagePicker();
  final AudioRecorder _audioRecorder = AudioRecorder();

  // ✨ THÊM CHÍNH XÁC HÀM NÀY VÀO ĐÂY ĐỂ VÁ LỖI
  // Hàm này cho phép các UI widget cập nhật trực tiếp state thông qua copyWith
  void update(JournalFormState newState) {
    state = newState;
  }

  // ✨ THÊM HÀM NÀY: Khởi tạo lại một State sạch sẽ hoàn toàn, không dính bẫy copyWith
  void resetForm(String newPrompt) {
    state = JournalFormState(
      currentPrompt: newPrompt,
      selectedType: state.selectedType, // 🔥 Giữ lại đúng Tab người dùng đang đứng (Ảnh/Ghi âm/Chữ)
      title: '',
      text: '',                         // Clear text
      mediaPath: null,                  // Clear TUYỆT ĐỐI đường dẫn ảnh và audio về null       // Clear sticker
      isRecording: false,
    );
  }

  // 📸 XỬ LÝ TẢI ẢNH (Từ Thư viện máy)
  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        state = state.copyWith(mediaPath: image.path, text: '🖼️ Đã đính kèm 1 bức ảnh ấm áp');
      }
    } catch (e) {
      // Xử lý lỗi quyền truy cập
    }
  }

  // 🎙️ XỬ LÝ BẮT ĐẦU GHI ÂM
  Future<void> startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final directory = await getTemporaryDirectory();
        final filePath = '${directory.path}/gratitude_${DateTime.now().millisecondsSinceEpoch}.m4a';

        await _audioRecorder.start(const RecordConfig(), path: filePath);
        state = state.copyWith(isRecording: true, mediaPath: null);
      }
    } catch (e) {
      state = state.copyWith(isRecording: false);
    }
  }

  // 🛑 XỬ LÝ DỪNG GHI ÂM
  Future<void> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      if (path != null) {
        state = state.copyWith(
            isRecording: false,
            mediaPath: path,
            text: '🎙️ Đã lưu lại đoạn thoại chữa lành'
        );
      }
    } catch (e) {
      state = state.copyWith(isRecording: false);
    }
  }

  // Xóa file media
  void clearMedia() {
    state = state.copyWith(mediaPath: null, text: '');
  }

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }
}

// Khai báo lại Provider form nhập liệu liên kết với Controller mới bên trên
final journalFormProvider = StateNotifierProvider<JournalFormNotifier, JournalFormState>((ref) {
  // Lấy câu hỏi ngẫu nhiên ban đầu
  final initialPrompt = ref.read(journalListProvider.notifier).getRandomPrompt();

  // ✨ SỬA TẠI ĐÂY: Khởi tạo chính xác JournalFormNotifier chứ không dùng class cũ nữa
  return JournalFormNotifier(JournalFormState(currentPrompt: initialPrompt));
});

// --- Đoạn code của journalListProvider và memoryRecallProvider giữ nguyên như cũ ---
class JournalNotifier extends StateNotifier<List<JournalEntry>> {
  final _random = Random();
  final List<String> _presetPrompts = [
    'Hôm nay có món ăn hay thức uống nào làm bạn thấy dễ chịu không? Hãy viết lại cảm giác lúc nhấm nháp nó nhé.',
    'Nghĩ về một người (hoặc một con vật) đã vô tình làm bạn mỉm cười hôm nay, dù hai bên chẳng nói với nhau câu nào.',
    'Góc nào trong nhà hoặc nơi làm việc mang lại cho bạn cảm giác yên tâm nhất lúc này?',
    'Có một giai điệu, một câu thoại trong phim, hay một bài đăng mạng xã hội nào hôm nay giữ chân bạn lại và làm bạn thấy \'nhẹ lòng\' một chút không?',

  ];
  JournalNotifier() : super([]);
  String getRandomPrompt() => _presetPrompts[_random.nextInt(_presetPrompts.length)];
  void addEntry(JournalFormState form) {
    state = [
      JournalEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        prompt: form.currentPrompt,
        inputType: form.selectedType,
        title: form.title,
        textContent: form.text,
        mediaPath: form.mediaPath,
        createdAt: DateTime.now(),
      ),
      ...state
    ];
  }
}
final journalListProvider = StateNotifierProvider<JournalNotifier, List<JournalEntry>>((ref) => JournalNotifier());
final memoryRecallProvider = Provider<JournalEntry?>((ref) => null);

// Provider quản lý số trang hiện tại (Mặc định là 0 - Tuần này)
final historyPageProvider = StateProvider<int>((ref) => 0);

// Provider tự động tính toán lọc danh sách Nhật ký thuộc về tuần được chọn
final weeklyEntriesProvider = Provider<List<JournalEntry>>((ref) {
  final allEntries = ref.watch(journalListProvider);
  final pageIndex = ref.watch(historyPageProvider);

  final now = DateTime.now();
  // Tìm ngày đầu tuần của tuần hiện tại (Giả định tuần bắt đầu từ Thứ 2)
  final currentWeekMonday = now.subtract(Duration(days: now.weekday - 1));

  // Xác định ranh giới (Start & End) của tuần dựa vào số trang phân trang
  final startOfWeek = DateTime(
      currentWeekMonday.year,
      currentWeekMonday.month,
      currentWeekMonday.day
  ).subtract(Duration(days: pageIndex * 7));

  final endOfWeek = startOfWeek.add(const Duration(days: 7));

  // Lọc các nhật ký nằm trong khoảng thời gian của tuần này
  return allEntries.where((entry) {
    return entry.createdAt.isAfter(startOfWeek) && entry.createdAt.isBefore(endOfWeek);
  }).toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt)); // Sắp xếp ngày mới nhất lên đầu
});