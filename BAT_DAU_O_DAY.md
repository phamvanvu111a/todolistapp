# 🚀 BẮT ĐẦU TỪ ĐÂY - Hướng Dẫn Học Flutter

## 👋 Chào Mừng Bạn Đến Với Flutter!

Bạn đang có một ứng dụng **To-Do List** hoàn chỉnh với các tính năng:
- ✅ Thêm/Xóa/Đánh dấu task
- ✅ Chọn deadline (ngày giờ)
- ✅ Thông báo nhắc nhở
- ✅ Lưu dữ liệu vào bộ nhớ
- ✅ Giao diện đẹp với gradient và màu sắc
- ✅ Vuốt để xóa với nút UNDO

---

## 📚 TÀI LIỆU HỌC TẬP

Tôi đã tạo **4 tài liệu** để giúp bạn hiểu Flutter từ cơ bản đến nâng cao:

### 1️⃣ **README_VIETNAMESE.md** (Đọc đầu tiên!)
📖 **Nội dung:**
- Giải thích tất cả khái niệm cơ bản (class, extends, @override, async/await)
- Giải thích chi tiết TỪNG DÒNG CODE trong main.dart
- Ví dụ dễ hiểu cho người mới
- Vòng đời widget
- Cách Flutter hoạt động

🎯 **Đọc khi:** Bạn chưa biết gì về Flutter/Dart

---

### 2️⃣ **QUICK_REFERENCE_VI.md** (Tham khảo nhanh)
📖 **Nội dung:**
- Bảng từ khóa quan trọng
- Widget cơ bản (Column, Row, Container, Text, Button)
- Kiểu dữ liệu (String, int, List, Map)
- Vòng lặp & điều kiện
- Hàm (functions)
- Lưu trữ dữ liệu
- Navigation

🎯 **Đọc khi:** Bạn cần tra cứu cú pháp nhanh

---

### 3️⃣ **APP_STRUCTURE_VI.md** (Cấu trúc app)
📖 **Nội dung:**
- Cấu trúc file project
- Cấu trúc main.dart chi tiết
- Widget tree
- Luồng dữ liệu (data flow)
- Cấu trúc task object
- Hệ thống thông báo
- Theme & styling

🎯 **Đọc khi:** Bạn muốn hiểu cách app được tổ chức

---

### 4️⃣ **BAT_DAU_O_DAY.md** (File này)
📖 **Nội dung:**
- Hướng dẫn bắt đầu
- Lộ trình học
- Bài tập thực hành
- Tips & tricks

🎯 **Đọc khi:** Bạn muốn biết nên học gì trước

---

## 🗺️ LỘ TRÌNH HỌC (7 NGÀY)

### 📅 Ngày 1: Làm Quen
- [ ] Đọc **README_VIETNAMESE.md** phần 1-6 (Khái niệm cơ bản)
- [ ] Hiểu được: class, extends, @override, async/await
- [ ] Chạy app và xem nó hoạt động
- [ ] Thử thêm/xóa task

**Mục tiêu:** Hiểu Flutter là gì, Widget là gì

---

### 📅 Ngày 2: Đọc Code
- [ ] Đọc **README_VIETNAMESE.md** phần 7 (Giải thích code)
- [ ] Mở `main.dart` và đọc từng phần
- [ ] Tìm các hàm: `_addTask()`, `_toggleDone()`, `_saveTasks()`
- [ ] Hiểu luồng hoạt động

**Mục tiêu:** Hiểu code trong main.dart

---

### 📅 Ngày 3: Thực Hành Nhỏ
- [ ] Thay đổi màu sắc gradient
- [ ] Thay đổi font size của tiêu đề
- [ ] Thêm 1 màu mới vào `_taskColors`
- [ ] Thay đổi icon của FloatingActionButton

**Mục tiêu:** Tự tin chỉnh sửa UI

---

### 📅 Ngày 4: Widget Cơ Bản
- [ ] Đọc **QUICK_REFERENCE_VI.md** phần Widget
- [ ] Thử tạo 1 file mới với StatelessWidget đơn giản
- [ ] Tạo 1 Column với 3 Text
- [ ] Tạo 1 Row với 2 Icon

**Mục tiêu:** Hiểu cách tạo widget

---

### 📅 Ngày 5: State Management
- [ ] Đọc lại phần StatefulWidget
- [ ] Tạo 1 Counter app đơn giản
- [ ] Hiểu cách `setState()` hoạt động
- [ ] Thử thêm 1 biến state mới vào TodoPage

**Mục tiêu:** Hiểu State và setState()

---

### 📅 Ngày 6: Thêm Tính Năng
- [ ] Thêm nút "Delete All" để xóa tất cả task
- [ ] Thêm bộ đếm task đã hoàn thành
- [ ] Thay đổi cách sắp xếp task
- [ ] Thêm animation khi thêm task

**Mục tiêu:** Tự thêm tính năng mới

---

### 📅 Ngày 7: Ôn Tập & Nâng Cao
- [ ] Đọc lại tất cả tài liệu
- [ ] Thử tạo 1 app mới từ đầu (Counter, Notes)
- [ ] Tìm hiểu về Navigation
- [ ] Tìm hiểu về Provider (State Management)

**Mục tiêu:** Tự tin tạo app mới

---

## 💪 BÀI TẬP THỰC HÀNH

### ⭐ Cấp Độ 1: Dễ (Ngày 3)

#### Bài 1: Thay Đổi Màu Sắc
```dart
// Tìm dòng này trong main.dart
colors: [
  Color(0xFF667eea),
  Color(0xFF764ba2),
  Color(0xFFF093FB),
],

// Thay đổi thành màu khác (tìm màu tại: https://flatuicolors.com/)
colors: [
  Color(0xFF3498db), // Xanh dương
  Color(0xFF2ecc71), // Xanh lá
  Color(0xFFe74c3c), // Đỏ
],
```

#### Bài 2: Thay Đổi Tiêu Đề
```dart
// Tìm dòng này
const Text(
  '🕒 To-Do with Deadline',
  ...
)

// Thay đổi thành
const Text(
  '📝 Danh Sách Công Việc',
  ...
)
```

#### Bài 3: Thêm Màu Task Mới
```dart
// Tìm _taskColors và thêm màu mới
final List<Color> _taskColors = [
  Color(0xFFFF6B6B),
  Color(0xFF4ECDC4),
  // ... các màu khác
  Color(0xFF00D2FF), // ← Thêm màu mới ở đây
];
```

---

### ⭐⭐ Cấp Độ 2: Trung Bình (Ngày 6)

#### Bài 4: Thêm Nút "Xóa Tất Cả Task Đã Hoàn Thành"
```dart
// Thêm hàm mới
void _deleteCompletedTasks() {
  setState(() {
    _tasks.removeWhere((task) => task['done'] == true);
  });
  _saveTasks();
}

// Thêm nút trong _buildHeader()
IconButton(
  onPressed: _deleteCompletedTasks,
  icon: const Icon(Icons.delete_outline, color: Colors.white),
  tooltip: 'Xóa task đã xong',
)
```

#### Bài 5: Hiển Thị Số Task Đã Hoàn Thành
```dart
// Thay đổi dòng này
Text(
  '${_tasks.where((t) => !t['done']).length} tasks remaining',
  ...
)

// Thành
Text(
  '${_tasks.where((t) => !t['done']).length} chưa xong, '
  '${_tasks.where((t) => t['done']).length} đã xong',
  ...
)
```

#### Bài 6: Thêm Tìm Kiếm Task
```dart
// Thêm biến state
String _searchQuery = '';

// Thêm TextField tìm kiếm
TextField(
  decoration: InputDecoration(hintText: 'Tìm kiếm...'),
  onChanged: (value) {
    setState(() {
      _searchQuery = value;
    });
  },
)

// Lọc task trong _buildTaskList()
final filteredTasks = _tasks.where((task) {
  return task['title'].toLowerCase().contains(_searchQuery.toLowerCase());
}).toList();

// Dùng filteredTasks thay vì _tasks trong ListView.builder
```

---

### ⭐⭐⭐ Cấp Độ 3: Khó (Ngày 7+)

#### Bài 7: Thêm Chức Năng Sửa Task
```dart
// Thêm hàm edit
void _editTask(int index) async {
  final controller = TextEditingController(text: _tasks[index]['title']);
  
  final newTitle = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Sửa Task'),
      content: TextField(controller: controller),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Hủy'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text('Lưu'),
        ),
      ],
    ),
  );
  
  if (newTitle != null && newTitle.isNotEmpty) {
    setState(() {
      _tasks[index]['title'] = newTitle;
    });
    _saveTasks();
  }
}

// Thêm nút edit trong ListTile
trailing: IconButton(
  icon: Icon(Icons.edit),
  onPressed: () => _editTask(index),
)
```

#### Bài 8: Thêm Categories (Danh mục)
- Thêm field 'category' vào task
- Tạo dropdown chọn category
- Lọc task theo category
- Hiển thị chip category trên mỗi task

#### Bài 9: Thêm Priority (Độ ưu tiên)
- Thêm field 'priority' (High, Medium, Low)
- Hiển thị icon priority
- Sắp xếp theo priority
- Màu sắc khác nhau cho mỗi priority

---

## 🎯 TIPS HỌC HIỆU QUẢ

### 1. **Hot Reload là Bạn Thân**
```
Ctrl + S (hoặc Save) → Hot Reload
Shift + Ctrl + F5 → Hot Restart
```
Mỗi khi thay đổi code, nhấn Ctrl+S để xem ngay kết quả!

### 2. **Đọc Error Message**
Flutter báo lỗi rất chi tiết. Đừng sợ lỗi, hãy đọc kỹ!

```
Error: The method 'add' isn't defined for the type 'String'.
       ^^^
       Lỗi ở đây: bạn đang gọi add() trên String (sai!)
```

### 3. **Dùng print() để Debug**
```dart
void _addTask() {
  print('_addTask được gọi'); // ← Thêm dòng này
  final text = _controller.text;
  print('Text: $text'); // ← Xem giá trị text
  // ...
}
```

### 4. **Chia Nhỏ Widget**
Thay vì 1 widget khổng lồ, chia thành nhiều widget nhỏ:
```dart
// ❌ Không tốt
Widget build(BuildContext context) {
  return Container(
    child: Column(
      children: [
        // 100 dòng code ở đây
      ],
    ),
  );
}

// ✅ Tốt
Widget build(BuildContext context) {
  return Container(
    child: Column(
      children: [
        _buildHeader(),
        _buildBody(),
        _buildFooter(),
      ],
    ),
  );
}
```

### 5. **Dùng const Khi Có Thể**
```dart
// ❌ Không tốt
Text('Hello')

// ✅ Tốt hơn
const Text('Hello')
```

---

## 🔧 CÔNG CỤ HỮU ÍCH

### 1. **VS Code Extensions**
- Flutter
- Dart
- Awesome Flutter Snippets
- Flutter Widget Snippets

### 2. **Websites**
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Pad](https://dartpad.dev/) - Code online
- [Pub.dev](https://pub.dev/) - Packages
- [Flutter Widget of the Week](https://www.youtube.com/playlist?list=PLjxrf2q8roU23XGwz3Km7sQZFTdB996iG)

### 3. **Communities**
- Flutter Vietnam Facebook Group
- Stack Overflow
- Reddit r/FlutterDev

---

## 🎓 HỌC THÊM SAU KHI XONG 7 NGÀY

### 1. **Navigation & Routing**
Học cách chuyển trang:
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondPage()),
);
```

### 2. **State Management**
- Provider
- Riverpod
- Bloc

### 3. **API & HTTP**
Kết nối với server:
```dart
import 'package:http/http.dart' as http;

final response = await http.get(Uri.parse('https://api.example.com/data'));
```

### 4. **Database**
- SQLite (sqflite)
- Hive
- Firebase

### 5. **Animation**
Làm app sinh động hơn với animation!

---

## 🎉 LỜI KHUYÊN CUỐI CÙNG

1. **Đừng vội vàng** - Học từng bước, hiểu kỹ trước khi sang phần mới
2. **Code mỗi ngày** - Dù chỉ 30 phút
3. **Đừng sợ lỗi** - Lỗi là cách tốt nhất để học
4. **Hỏi khi cần** - Cộng đồng Flutter rất thân thiện
5. **Làm project thực tế** - Học qua làm là hiệu quả nhất

---

## 📞 CẦN GIÚP ĐỠ?

Nếu bạn gặp khó khăn:
1. Đọc lại tài liệu
2. Google với từ khóa "Flutter + [vấn đề của bạn]"
3. Hỏi trên Stack Overflow
4. Tham gia Flutter Vietnam group

---

**Chúc bạn học Flutter thành công! 🚀**

*Hãy nhớ: Mọi developer giỏi đều từng là người mới bắt đầu!*


