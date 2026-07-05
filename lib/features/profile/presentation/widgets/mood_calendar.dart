import 'package:flutter/material.dart';

class MoodCalendar extends StatefulWidget {
  const MoodCalendar({super.key});

  @override
  State<MoodCalendar> createState() => _MoodCalendarState();
}

class _MoodCalendarState extends State<MoodCalendar> {
  // Trạng thái lưu trữ tháng/năm đang được hiển thị trên bộ lịch
  late DateTime _focusedMonth;
  late DateTime _currentActualMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    // Khởi tạo tháng tập trung ban đầu là tháng hiện tại (Đặt ngày là 1 để tránh lỗi cộng trừ ngày)
    _focusedMonth = DateTime(now.year, now.month, 1);
    _currentActualMonth = DateTime(now.year, now.month, 1);
  }

  // Hàm chuyển về tháng trước
  void _previousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    });
  }

  // Hàm tiến tới tháng sau
  void _nextMonth() {
    // Nếu tháng tiếp theo là tương lai thì không thực hiện
    if (_isNextMonthFuture()) return;

    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    });
  }

  // Kiểm tra xem tháng kế tiếp có phải là tương lai hay không
  bool _isNextMonthFuture() {
    final nextMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    return nextMonth.isAfter(_currentActualMonth);
  }

  @override
  Widget build(BuildContext context) {
    const textMain = Color(0xFF3E3A35);
    const textMuted = Color(0xFF8A847C);
    final canGoNext = !_isNextMonthFuture(); // Biến cờ xác định có cho phép bấm nút Next không

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HEADER: Tiêu đề tháng động + Nút điều hướng chuyển tháng
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tâm trạng tháng ${_focusedMonth.month}/${_focusedMonth.year}',
                style: const TextStyle(color: textMain, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  _buildArrowButton(
                    icon: Icons.chevron_left_rounded,
                    isEnabled: true,
                    onTap: _previousMonth,
                  ),
                  const SizedBox(width: 8),
                  _buildArrowButton(
                    icon: Icons.chevron_right_rounded,
                    isEnabled: canGoNext, // Truyền trạng thái chặn vào nút
                    onTap: canGoNext ? _nextMonth : null,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 2. WEEKDAYS HEADER: Tiêu đề các thứ trong tuần (CN -> T7)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7']
                .map((day) => Expanded(
              child: Text(
                day,
                textAlign: TextAlign.center,
                style: const TextStyle(color: textMuted, fontSize: 11, fontWeight: FontWeight.w500),
              ),
            ))
                .toList(),
          ),
          const SizedBox(height: 10),

          // 3. GRIDVIEW: Lưới ngày hiển thị động hoàn toàn
          _buildMoodCalendarGrid(),
          const SizedBox(height: 20),

          // 4. LEGEND: Chú thích ý nghĩa Emoji
          const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _LegendItem(emoji: '🥳', label: 'Mệt'),
                SizedBox(width: 12),
                _LegendItem(emoji: '😊', label: 'Ổn'),
                SizedBox(width: 12),
                _LegendItem(emoji: '🔥', label: 'Hào hứng'),
                SizedBox(width: 12),
                Row(
                  children: [
                    Text('○', style: TextStyle(color: textMuted, fontSize: 12)),
                    SizedBox(width: 4),
                    Text('Chưa check-in', style: TextStyle(color: textMuted, fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget nút mũi tên chuyển tháng cấu hình vô hiệu hóa thông minh
  Widget _buildArrowButton({
    required IconData icon,
    required bool isEnabled,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isEnabled ? const Color(0xFFF3F2EC) : const Color(0xFFF7F7F5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isEnabled ? const Color(0xFF7A746D) : const Color(0xFFDDD9D0), // Làm mờ màu icon nếu bị chặn
          size: 18,
        ),
      ),
    );
  }

  // Thuật toán dựng ma trận lưới ngày tự động hoàn chỉnh
  Widget _buildMoodCalendarGrid() {
    final List<Widget> gridItems = [];

    // Bước A: Tính ngày đầu tiên của tháng rơi vào thứ mấy
    // Trong Dart: 1 = Thứ Hai, ..., 6 = Thứ Bảy, 7 = Chủ Nhật.
    final firstDayOfWeek = DateTime(_focusedMonth.year, _focusedMonth.month, 1).weekday;

    // Vì lịch của bạn bắt đầu bằng Chủ Nhật (CN), ta quy đổi để biết số ô trống cần đệm:
    // Nếu là Chủ Nhật (7) -> Đệm 0 ô. Nếu là Thứ Hai (1) -> Đệm 1 ô, ... Thứ Bảy (6) -> Đệm 6 ô.
    final paddingDays = firstDayOfWeek == 7 ? 0 : firstDayOfWeek;

    // Tiến hành chèn các ô trống (SizedBox) vào đầu lưới lịch
    for (int i = 0; i < paddingDays; i++) {
      gridItems.add(const SizedBox());
    }

    // Bước B: Tính tổng số ngày trong tháng đang chọn
    // Thủ thuật Dart: Tháng kế tiếp lấy ngày số 0 sẽ tự động trả về ngày cuối cùng của tháng này.
    final totalDaysInMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;

    // Bước C: Mock dữ liệu phân bổ theo Tháng/Ngày để tránh lật trang nào cũng hiện dữ liệu cũ
    // (Trong dự án thực tế, dữ liệu này sẽ được gọi từ Bloc/Riverpod dựa trên _focusedMonth)
    final Map<String, String> monthlyMockData = _getMockDataForMonth(_focusedMonth.year, _focusedMonth.month);

    // Bước D: Chạy vòng lặp tạo danh sách các ngày
    for (int day = 1; day <= totalDaysInMonth; day++) {
      final dayKey = '$day';

      if (monthlyMockData.containsKey(dayKey)) {
        final status = monthlyMockData[dayKey]!;
        if (status.contains('_dot')) {
          gridItems.add(Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(status.split('_')[0], style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 2),
              Container(width: 4, height: 4, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle))
            ],
          ));
        } else {
          gridItems.add(Center(child: Text(status, style: const TextStyle(fontSize: 18))));
        }
      } else {
        // Ngày chưa check-in: Hiển thị số ngày màu xám nhẹ ấm áp
        gridItems.add(Center(
          child: Text(
            '$day',
            style: const TextStyle(color: Color(0xFFDDD9D0), fontSize: 13, fontWeight: FontWeight.w400),
          ),
        ));
      }
    }

    return GridView.count(
      crossAxisCount: 7, // 7 ngày trong tuần
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 8,
      children: gridItems,
    );
  }

  // Hàm sinh dữ liệu mẫu theo tháng để demo chuyển đổi mượt mà
  Map<String, String> _getMockDataForMonth(int year, int month) {
    final now = DateTime.now();
    // Chỉ hiển thị tâm trạng mẫu đầy đủ cho tháng hiện tại của thiết bị
    if (year == now.year && month == now.month) {
      return {
        '3': '😊', '5': '🔥', '6': '🥳', '8': '😊', '9': '😊', '10': '🔥', '12': '🥳',
        '13': '😊', '15': '🔥', '17': '🥳', '18': '😊', '19': '🔥', '20': '😊', '22': '😊', '23': '🔥', '24': '😊_dot',
      };
    }
    // Các tháng trước đó hiển thị thưa thớt hơn để tạo cảm giác thực tế
    if (month % 2 == 0) {
      return {'1': '😊', '2': '🔥', '10': '🥳', '15': '😊', '20': '🔥'};
    }
    return {'5': '🥳', '6': '😊', '12': '🔥', '18': '🥳', '25': '😊'};
  }
}

class _LegendItem extends StatelessWidget {
  final String emoji;
  final String label;
  const _LegendItem({required this.emoji, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 13)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Color(0xFF8A847C), fontSize: 12)),
      ],
    );
  }
}