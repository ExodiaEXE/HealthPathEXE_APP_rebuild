import 'package:flutter/material.dart';

class EditProfileBottomSheet extends StatefulWidget {
  final String currentName;
  final String currentEmail;
  final Function(String newName, String newEmail) onComplete;

  const EditProfileBottomSheet({
    super.key,
    required this.currentName,
    required this.currentEmail,
    required this.onComplete,
  });

  @override
  State<EditProfileBottomSheet> createState() => _EditProfileBottomSheetState();
}

class _EditProfileBottomSheetState extends State<EditProfileBottomSheet> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _emailController = TextEditingController(text: widget.currentEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  // Widget build(BuildContext context) {
  //   const labelStyle = TextStyle(
  //     color: Color(0xFF3E3A35),
  //     fontSize: 16,
  //     fontWeight: FontWeight.bold,
  //   );
  //
  //   return Padding(
  //     // Tự động đẩy giao diện lên khi bàn phím điện thoại bật lên
  //     padding: EdgeInsets.only(
  //       left: 24.0,
  //       right: 24.0,
  //       top: 12.0,
  //       bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
  //     ),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.min, // Ôm khít nội dung vừa đủ
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Thanh Handle Bar nhỏ ở trên cùng của Bottom Sheet
  //         Center(
  //           child: Container(
  //             width: 48,
  //             height: 4,
  //             decoration: BoxDecoration(
  //               color: const Color(0xFFDDD9D0),
  //               borderRadius: BorderRadius.circular(2),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 28),
  //
  //         // 1. Ô nhập tên người dùng
  //         const Text('Tên người dùng', style: labelStyle),
  //         const SizedBox(height: 8),
  //         TextField(
  //           controller: _nameController,
  //           style: const TextStyle(color: Color(0xFF3E3A35), fontSize: 16),
  //           decoration: InputDecoration(
  //             filled: true,
  //             fillColor: const Color(0xFFF4F3EE), // Màu nền xám ấm nhẹ theo ảnh
  //             contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  //             border: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(28),
  //               borderSide: BorderSide.none,
  //             ),
  //             suffixIcon: const Padding(
  //               padding: EdgeInsets.only(right: 12.0),
  //               child: Icon(Icons.edit_outlined, color: Color(0xFFBCB7AE), size: 22),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 20),
  //
  //         // 2. Ô nhập Email liên kết
  //         const Text('Email liên kết', style: labelStyle),
  //         const SizedBox(height: 8),
  //         TextField(
  //           controller: _emailController,
  //           keyboardType: TextInputType.emailAddress,
  //           style: const TextStyle(color: Color(0xFF3E3A35), fontSize: 16),
  //           decoration: InputDecoration(
  //             filled: true,
  //             fillColor: const Color(0xFFF4F3EE),
  //             contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  //             border: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(28),
  //               borderSide: BorderSide.none,
  //             ),
  //             suffixIcon: const Padding(
  //               padding: EdgeInsets.only(right: 12.0),
  //               child: Icon(Icons.verified_user_outlined, color: Color(0xFF658560), size: 22),
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 32),
  //
  //         // 3. Nút Hoàn tất (Màu xanh rêu đậm sang trọng)
  //         SizedBox(
  //           width: double.infinity,
  //           height: 54,
  //           child: ElevatedButton(
  //             onPressed: () {
  //               widget.onComplete(_nameController.text, _emailController.text);
  //               Navigator.pop(context); // Đóng Bottom Sheet
  //             },
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: const Color(0xFF425A42), // Chuẩn tone màu xanh đậm của nút Hoàn tất
  //               foregroundColor: Colors.white,
  //               shape: const StadiumBorder(),
  //               elevation: 0,
  //             ),
  //             child: const Text(
  //               'Hoàn tất',
  //               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  //  }
  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      color: Color(0xFF3E3A35),
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    return Padding(
      // Giữ nguyên phần padding tính toán theo bàn phím của bạn
      padding: EdgeInsets.only(
        left: 24.0,
        right: 24.0,
        top: 12.0,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
      ),
      // 🟢 GIẢI PHÁP: Bọc SingleChildScrollView ở ngoài Column
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min, // Lúc này min sẽ hoạt động an toàn
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thanh Handle Bar nhỏ ở trên cùng của Bottom Sheet
            Center(
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDD9D0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 28),

            // 1. Ô nhập tên người dùng
            const Text('Tên người dùng', style: labelStyle),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Color(0xFF3E3A35), fontSize: 16),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF4F3EE),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: const Padding(
                  padding: EdgeInsets.only(right: 12.0),
                  child: Icon(Icons.edit_outlined, color: Color(0xFFBCB7AE), size: 22),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 2. Ô nhập Email liên kết
            const Text('Email liên kết', style: labelStyle),
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: Color(0xFF3E3A35), fontSize: 16),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF4F3EE),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: const Padding(
                  padding: EdgeInsets.only(right: 12.0),
                  child: Icon(Icons.verified_user_outlined, color: Color(0xFF658560), size: 22),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 3. Nút Hoàn tất
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  widget.onComplete(_nameController.text, _emailController.text);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF425A42),
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
                child: const Text(
                  'Hoàn tất',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
 }
