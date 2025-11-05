# 🏗️ Cấu Trúc Ứng Dụng To-Do List

## 📂 Cấu Trúc File

```
todolistapp/
├── android/                    # Code Android native
├── ios/                        # Code iOS native
├── lib/
│   └── main.dart              # ⭐ File chính của app
├── pubspec.yaml               # Quản lý dependencies (thư viện)
├── README_VIETNAMESE.md       # Hướng dẫn chi tiết
├── QUICK_REFERENCE_VI.md      # Tài liệu tham khảo nhanh
└── APP_STRUCTURE_VI.md        # File này
```

---

## 🎯 Cấu Trúc main.dart

```
main.dart (600+ dòng)
│
├── 1. IMPORTS (Dòng 1-8)
│   ├── flutter/material.dart
│   ├── shared_preferences
│   ├── flutter_local_notifications
│   └── timezone
│
├── 2. MAIN FUNCTION (Dòng 10-16)
│   └── Khởi tạo app
│
├── 3. NOTIFICATION SERVICE (Dòng 18-120)
│   ├── init() - Khởi tạo thông báo
│   ├── scheduleNotification() - Lên lịch thông báo
│   ├── cancelNotification() - Hủy thông báo
│   └── showTestNotification() - Test thông báo
│
├── 4. MY APP (Dòng 122-135)
│   └── StatelessWidget - Cấu hình app
│
└── 5. TODO PAGE (Dòng 137-600+)
    ├── TodoPage (StatefulWidget)
    └── _TodoPageState (State)
        ├── Biến state
        ├── Lifecycle methods
        ├── Business logic
        └── UI methods
```

---

## 🧩 Chi Tiết _TodoPageState

### 📊 Biến State (Dữ liệu)

```dart
class _TodoPageState extends State<TodoPage> {
  // 1. Controller cho ô nhập liệu
  final TextEditingController _controller = TextEditingController();
  
  // 2. Danh sách task
  final List<Map<String, dynamic>> _tasks = [];
  
  // 3. Service thông báo
  final _notif = NotificationService();
  
  // 4. Random number generator
  final random = Random();
  
  // 5. Bảng màu cho task
  final List<Color> _taskColors = [
    Color(0xFFFF6B6B), // Đỏ
    Color(0xFF4ECDC4), // Xanh ngọc
    Color(0xFFFFE66D), // Vàng
    // ... 5 màu khác
  ];
}
```

### 🔄 Lifecycle Methods (Vòng đời)

```
Widget được tạo
    ↓
initState() ← Chạy 1 lần đầu tiên
    ↓
build() ← Vẽ giao diện
    ↓
User tương tác (thêm/xóa task)
    ↓
setState() ← Cập nhật state
    ↓
build() ← Vẽ lại giao diện
    ↓
dispose() ← Dọn dẹp khi widget bị xóa
```

### 🛠️ Business Logic Methods

```dart
// 1. Lưu/Tải dữ liệu
_saveTasks()           // Lưu vào SharedPreferences
_loadTasks()           // Tải từ SharedPreferences
_clearAllData()        // Xóa tất cả dữ liệu

// 2. Quản lý task
_addTask()             // Thêm task mới
_toggleDone(index)     // Đánh dấu hoàn thành
_sortTasks()           // Sắp xếp task

// 3. UI helpers
_pickDeadline()        // Chọn ngày giờ deadline
```

### 🎨 UI Building Methods

```dart
build()                // Vẽ toàn bộ giao diện
_buildHeader()         // Vẽ phần header
_buildInputSection()   // Vẽ ô nhập liệu
_buildTaskList()       // Vẽ danh sách task
```

---

## 🎨 Cấu Trúc Widget Tree

```
MaterialApp
└── TodoPage (StatefulWidget)
    └── Scaffold
        ├── body: Container (Gradient background)
        │   └── SafeArea
        │       └── Column
        │           ├── _buildHeader()
        │           │   └── Padding
        │           │       └── Column
        │           │           ├── Row
        │           │           │   ├── Text (Tiêu đề)
        │           │           │   ├── IconButton (Test notification)
        │           │           │   └── IconButton (Clear data)
        │           │           └── Text (Task counter)
        │           │
        │           ├── _buildInputSection()
        │           │   └── Padding
        │           │       └── Container
        │           │           └── Row
        │           │               ├── Expanded
        │           │               │   └── TextField
        │           │               └── IconButton (Send)
        │           │
        │           └── Expanded
        │               └── _buildTaskList()
        │                   └── ListView.builder
        │                       └── Dismissible (mỗi task)
        │                           ├── background: Container (Nền đỏ khi vuốt)
        │                           └── child: Card
        │                               └── ListTile
        │                                   ├── leading: Checkbox
        │                                   ├── title: Text (Tên task)
        │                                   └── subtitle: Text (Deadline)
        │
        └── floatingActionButton: FloatingActionButton
```

---

## 📋 Cấu Trúc Dữ Liệu Task

```dart
Map<String, dynamic> task = {
  'id': 123456,                              // int - ID duy nhất
  'title': 'Học Flutter',                    // String - Tên task
  'done': false,                             // bool - Đã hoàn thành?
  'color': 0xFFFF6B6B,                       // int - Màu sắc (ARGB)
  'createdAt': '2024-01-15T10:30:00.000',   // String - Ngày tạo (ISO 8601)
  'deadline': '2024-01-20T18:00:00.000',    // String - Deadline (ISO 8601)
};
```

### Ví dụ Danh Sách Tasks:

```dart
_tasks = [
  {
    'id': 123,
    'title': 'Học Flutter',
    'done': false,
    'color': 0xFFFF6B6B,
    'createdAt': '2024-01-15T10:00:00.000',
    'deadline': '2024-01-20T18:00:00.000',
  },
  {
    'id': 456,
    'title': 'Làm bài tập',
    'done': true,
    'color': 0xFF4ECDC4,
    'createdAt': '2024-01-15T11:00:00.000',
    'deadline': '2024-01-18T20:00:00.000',
  },
];
```

---

## 🔄 Luồng Dữ Liệu

### 1️⃣ Khi Mở App

```
User mở app
    ↓
main() chạy
    ↓
Khởi tạo Flutter, Timezone, Notifications
    ↓
runApp(MyApp())
    ↓
MyApp.build() → MaterialApp
    ↓
MaterialApp hiển thị TodoPage
    ↓
TodoPage.createState() → _TodoPageState
    ↓
_TodoPageState.initState()
    ↓
_loadTasks() → Đọc từ SharedPreferences
    ↓
setState() → Cập nhật _tasks
    ↓
build() → Vẽ giao diện
    ↓
ListView.builder → Tạo từng task card
```

### 2️⃣ Khi Thêm Task

```
User nhập text "Học Flutter"
    ↓
User nhấn nút Send
    ↓
_addTask() được gọi
    ↓
Kiểm tra text không rỗng
    ↓
_pickDeadline() → Hiện DatePicker
    ↓
User chọn ngày: 20/01/2024
    ↓
Hiện TimePicker
    ↓
User chọn giờ: 18:00
    ↓
Tạo task object:
{
  id: 123456 (random),
  title: "Học Flutter",
  done: false,
  color: 0xFFFF6B6B (random),
  createdAt: "2024-01-15T10:30:00.000",
  deadline: "2024-01-20T18:00:00.000"
}
    ↓
setState(() { _tasks.add(newTask) })
    ↓
_sortTasks() → Sắp xếp (chưa xong trước, đã xong sau)
    ↓
build() → Vẽ lại giao diện
    ↓
ListView.builder tạo item mới
    ↓
_notif.scheduleNotification() → Lên lịch thông báo
    ↓
_saveTasks() → Lưu vào SharedPreferences
```

### 3️⃣ Khi Đánh Dấu Hoàn Thành

```
User nhấn checkbox của task
    ↓
_toggleDone(index) được gọi
    ↓
setState(() {
  _tasks[index]['done'] = !_tasks[index]['done']
})
    ↓
build() → Vẽ lại
    ↓
Task hiển thị với gạch ngang (nếu done = true)
    ↓
_saveTasks() → Lưu thay đổi
```

### 4️⃣ Khi Xóa Task (Vuốt)

```
User vuốt task từ phải sang trái
    ↓
Dismissible bắt đầu animation
    ↓
onDismissed() được gọi
    ↓
Lưu thông tin task vào biến tạm
    ↓
setState(() {
  _tasks.removeWhere((t) => t['id'] == taskId)
})
    ↓
_notif.cancelNotification(taskId)
    ↓
_saveTasks()
    ↓
build() → Vẽ lại (task đã mất)
    ↓
ScaffoldMessenger.showSnackBar()
    ↓
Hiện SnackBar với nút UNDO
    ↓
Nếu user nhấn UNDO:
  ├── setState(() { _tasks.add(task) })
  ├── _sortTasks()
  ├── _saveTasks()
  └── Lên lịch lại thông báo
```

---

## 💾 Lưu Trữ Dữ Liệu

### SharedPreferences Structure

```
SharedPreferences (Key-Value Storage)
│
└── "tasks" (key)
    └── JSON String (value)
        └── [
              {
                "id": 123,
                "title": "Học Flutter",
                "done": false,
                "color": 4294927723,
                "createdAt": "2024-01-15T10:00:00.000",
                "deadline": "2024-01-20T18:00:00.000"
              },
              {
                "id": 456,
                "title": "Làm bài tập",
                "done": true,
                ...
              }
            ]
```

### Quá Trình Lưu:

```
Dart Object (List<Map>)
    ↓
jsonEncode()
    ↓
JSON String
    ↓
SharedPreferences.setString('tasks', jsonString)
    ↓
Lưu vào bộ nhớ điện thoại
```

### Quá Trình Tải:

```
SharedPreferences.getString('tasks')
    ↓
JSON String
    ↓
jsonDecode()
    ↓
List<dynamic>
    ↓
Map to List<Map<String, dynamic>>
    ↓
_tasks
```

---

## 🔔 Hệ Thống Thông Báo

### Notification Flow:

```
User tạo task với deadline
    ↓
_notif.scheduleNotification(id, title, deadline)
    ↓
NotificationService.scheduleNotification()
    ↓
Tính toán thời gian thông báo (deadline - 5 phút)
    ↓
flutterLocalNotificationsPlugin.zonedSchedule()
    ↓
Lên lịch thông báo với Android/iOS
    ↓
Khi đến giờ:
    ↓
Hệ thống hiển thị thông báo
    ↓
User nhấn thông báo → Mở app
```

### Notification Data:

```dart
NotificationDetails(
  android: AndroidNotificationDetails(
    'task_channel',           // Channel ID
    'Task Reminders',         // Channel name
    channelDescription: '...',
    importance: Importance.max,
    priority: Priority.high,
    icon: '@mipmap/ic_launcher',
  ),
  iOS: DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
  ),
)
```

---

## 🎨 Theme & Styling

### Color Palette:

```dart
// Gradient Background
[
  Color(0xFF667eea),  // Tím nhạt
  Color(0xFF764ba2),  // Tím đậm
  Color(0xFFF093FB),  // Hồng
]

// Task Colors
[
  Color(0xFFFF6B6B),  // Đỏ san hô
  Color(0xFF4ECDC4),  // Xanh ngọc
  Color(0xFFFFE66D),  // Vàng
  Color(0xFF95E1D3),  // Xanh mint
  Color(0xFFFF9A9E),  // Hồng nhạt
  Color(0xFFA8E6CF),  // Xanh lá nhạt
  Color(0xFFFFD3B6),  // Cam nhạt
  Color(0xFFAA96DA),  // Tím lavender
]
```

### Typography:

```dart
// Header
fontSize: 32
fontWeight: FontWeight.bold
color: Colors.white

// Task Title
fontSize: 16
fontWeight: FontWeight.w500

// Task Subtitle (Deadline)
fontSize: 14
color: Colors.grey[600]
```

---

## 🔑 Key Concepts (Khái niệm quan trọng)

### 1. State Management
- **State**: Dữ liệu có thể thay đổi (_tasks, _controller)
- **setState()**: Báo Flutter vẽ lại UI
- **StatefulWidget**: Widget có state

### 2. Async Operations
- **async/await**: Chờ đợi tác vụ (load data, save data)
- **Future**: Giá trị trong tương lai
- **SharedPreferences**: Lưu trữ bất đồng bộ

### 3. Widget Composition
- **Build method**: Tạo widget tree
- **Reusable methods**: _buildHeader(), _buildTaskList()
- **Widget nesting**: Container → Column → Row → Text

### 4. User Interaction
- **GestureDetector**: Bắt sự kiện chạm
- **Dismissible**: Vuốt để xóa
- **TextField**: Nhập liệu
- **Button**: Nhấn nút

---

## 📊 Performance Tips

1. **const widgets**: Tái sử dụng, không tạo lại
2. **ListView.builder**: Chỉ vẽ item hiển thị
3. **Keys**: Giúp Flutter nhận diện widget
4. **Avoid rebuilds**: Chỉ setState khi cần thiết

---

**Hy vọng tài liệu này giúp bạn hiểu rõ cấu trúc app! 🚀**

