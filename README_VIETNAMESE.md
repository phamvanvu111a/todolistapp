# 📚 Hướng Dẫn Flutter Cho Người Mới Bắt Đầu

## 🎯 Mục Đích
File này giải thích **CHI TIẾT** mọi thứ trong `main.dart` để bạn hiểu Flutter hoạt động như thế nào.

---

## 📖 MỤC LỤC

1. [Khái Niệm Cơ Bản](#1-khái-niệm-cơ-bản)
2. [Import và Package](#2-import-và-package)
3. [Hàm main()](#3-hàm-main)
4. [Class và Object](#4-class-và-object)
5. [Widget là gì?](#5-widget-là-gì)
6. [StatelessWidget vs StatefulWidget](#6-statelesswidget-vs-statefulwidget)
7. [Giải Thích Chi Tiết Code](#7-giải-thích-chi-tiết-code)

---

## 1. KHÁI NIỆM CƠ BẢN

### 🔹 Class (Lớp)
**Class** là một "bản thiết kế" để tạo ra các object (đối tượng).

**Ví dụ đời thực:**
```dart
// Class giống như bản vẽ thiết kế một chiếc xe
class Car {
  String color;    // Thuộc tính: màu sắc
  int speed;       // Thuộc tính: tốc độ
  
  void drive() {   // Phương thức: hành động lái xe
    print('Xe đang chạy với tốc độ $speed km/h');
  }
}

// Tạo object từ class
Car mycar = Car();
mycar.color = 'red';
mycar.speed = 100;
mycar.drive(); // In ra: Xe đang chạy với tốc độ 100 km/h
```

### 🔹 Extends (Kế thừa)
**Extends** có nghĩa là "kế thừa" - lấy tất cả tính năng từ class cha.

```dart
// Class cha
class Animal {
  void eat() {
    print('Động vật đang ăn');
  }
}

// Class con kế thừa từ Animal
class Dog extends Animal {
  void bark() {
    print('Gâu gâu!');
  }
}

Dog myDog = Dog();
myDog.eat();  // Có thể dùng vì kế thừa từ Animal
myDog.bark(); // Có thể dùng vì là của Dog
```

### 🔹 @override (Ghi đè)
**@override** có nghĩa là "viết lại" một phương thức từ class cha.

```dart
class Animal {
  void makeSound() {
    print('Động vật kêu');
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print('Meo meo!'); // Viết lại phương thức của Animal
  }
}

Cat myCat = Cat();
myCat.makeSound(); // In ra: Meo meo! (không phải "Động vật kêu")
```

### 🔹 Async/Await (Bất đồng bộ)
**async/await** dùng để chờ một tác vụ hoàn thành (như tải dữ liệu, lưu file).

```dart
// Không dùng async - code chạy tuần tự
void normalFunction() {
  print('1');
  print('2');
  print('3');
}
// Kết quả: 1, 2, 3

// Dùng async - chờ tác vụ hoàn thành
Future<void> asyncFunction() async {
  print('1');
  await Future.delayed(Duration(seconds: 2)); // Chờ 2 giây
  print('2');
  print('3');
}
// Kết quả: 1, (chờ 2 giây), 2, 3
```

### 🔹 setState()
**setState()** báo cho Flutter biết "dữ liệu đã thay đổi, vẽ lại giao diện!".

```dart
int counter = 0;

void increaseCounter() {
  setState(() {
    counter++; // Tăng counter lên 1
  });
  // Flutter sẽ vẽ lại giao diện với giá trị counter mới
}
```

---

## 2. IMPORT VÀ PACKAGE

```dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'dart:convert';
import 'dart:math';
```

### Giải thích:
- **`import`**: Nhập thư viện vào để sử dụng
- **`package:flutter/material.dart`**: Thư viện UI của Flutter (Button, Text, Card, v.v.)
- **`shared_preferences`**: Lưu dữ liệu vào bộ nhớ điện thoại
- **`flutter_local_notifications`**: Hiển thị thông báo
- **`timezone`**: Xử lý múi giờ
- **`dart:convert`**: Chuyển đổi dữ liệu (JSON)
- **`dart:math`**: Toán học (số ngẫu nhiên, v.v.)

---

## 3. HÀM MAIN()

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  await NotificationService().init();
  runApp(MyApp());
}
```

### Giải thích:
- **`void main()`**: Điểm bắt đầu của ứng dụng (như nút Start)
- **`async`**: Hàm này có thể chờ đợi (vì có `await`)
- **`WidgetsFlutterBinding.ensureInitialized()`**: Khởi tạo Flutter trước khi chạy
- **`tz.initializeTimeZones()`**: Khởi tạo múi giờ
- **`await NotificationService().init()`**: Chờ thông báo được khởi tạo
- **`runApp(MyApp())`**: Chạy ứng dụng với widget `MyApp`

---

## 4. CLASS VÀ OBJECT

### NotificationService Class

```dart
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();
  
  // ...
}
```

### Giải thích:
- **Singleton Pattern**: Chỉ có 1 instance duy nhất của NotificationService
- **`static`**: Biến thuộc về class, không phải object
- **`factory`**: Constructor đặc biệt, trả về instance có sẵn
- **`_internal()`**: Constructor riêng tư (chỉ dùng trong class)

**Tại sao dùng Singleton?**
- Đảm bảo chỉ có 1 service quản lý thông báo
- Tiết kiệm bộ nhớ

---

## 5. WIDGET LÀ GÌ?

**Widget** = Mọi thứ bạn thấy trên màn hình!

```
App
├── Text (chữ)
├── Button (nút bấm)
├── Image (hình ảnh)
├── Card (thẻ)
└── Container (hộp chứa)
```

**Mọi thứ trong Flutter đều là Widget!**

---

## 6. STATELESSWIDGET VS STATEFULWIDGET

### 🔹 StatelessWidget (Widget Không Đổi)
Widget **KHÔNG** thay đổi sau khi được tạo.

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      home: TodoPage(),
    );
  }
}
```

**Ví dụ:** Logo, tiêu đề cố định, icon

### 🔹 StatefulWidget (Widget Có Thể Đổi)
Widget **CÓ THỂ** thay đổi (như danh sách task, counter).

```dart
class TodoPage extends StatefulWidget {
  @override
  _TodoPageState createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  List<String> tasks = []; // Dữ liệu có thể thay đổi
  
  void addTask(String task) {
    setState(() {
      tasks.add(task); // Thêm task mới
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Text(tasks[index]);
        },
      ),
    );
  }
}
```

**Tại sao cần 2 class?**
- **TodoPage**: Widget chính (không đổi)
- **_TodoPageState**: Quản lý dữ liệu (có thể đổi)

---

## 7. GIẢI THÍCH CHI TIẾT CODE

### 📌 Phần 1: Khởi Tạo Biến

```dart
class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _tasks = [];
  final _notif = NotificationService();
  final random = Random();
```

**Giải thích:**
- **`final`**: Biến không thể gán lại (nhưng nội dung có thể thay đổi)
- **`TextEditingController`**: Quản lý text trong ô nhập liệu
- **`List<Map<String, dynamic>>`**: Danh sách các task
  - `List`: Mảng
  - `Map`: Giống object (có key-value)
  - `String`: Key là chuỗi
  - `dynamic`: Value có thể là bất kỳ kiểu gì
- **`Random()`**: Tạo số ngẫu nhiên

**Ví dụ Map:**
```dart
Map<String, dynamic> task = {
  'id': 123,
  'title': 'Học Flutter',
  'done': false,
  'color': 0xFFFF6B6B,
};

print(task['title']); // In ra: Học Flutter
```

### 📌 Phần 2: initState()

```dart
@override
void initState() {
  super.initState();
  _loadTasks();
}
```

**Giải thích:**
- **`initState()`**: Chạy 1 lần khi widget được tạo
- **`super.initState()`**: Gọi initState() của class cha
- **`_loadTasks()`**: Tải dữ liệu đã lưu

**Vòng đời widget:**
```
1. initState()     ← Chạy 1 lần khi tạo
2. build()         ← Vẽ giao diện
3. setState()      ← Cập nhật dữ liệu
4. build()         ← Vẽ lại giao diện
5. dispose()       ← Dọn dẹp khi xóa widget
```

### 📌 Phần 3: Lưu và Tải Dữ Liệu

```dart
Future<void> _saveTasks() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('tasks', jsonEncode(_tasks));
}
```

**Giải thích từng dòng:**
1. **`Future<void>`**: Hàm trả về "tương lai" (chờ đợi), không trả giá trị
2. **`async`**: Hàm này có thể chờ đợi
3. **`final prefs = await SharedPreferences.getInstance()`**:
   - Lấy SharedPreferences (bộ nhớ lưu trữ)
   - `await`: Chờ cho đến khi lấy được
4. **`jsonEncode(_tasks)`**: Chuyển List thành chuỗi JSON
5. **`prefs.setString('tasks', ...)`**: Lưu chuỗi JSON với key là 'tasks'

**Ví dụ:**
```dart
// Dữ liệu gốc
_tasks = [
  {'id': 1, 'title': 'Học Flutter', 'done': false},
  {'id': 2, 'title': 'Làm bài tập', 'done': true},
];

// Sau khi jsonEncode
"[{\"id\":1,\"title\":\"Học Flutter\",\"done\":false},{\"id\":2,\"title\":\"Làm bài tập\",\"done\":true}]"

// Lưu vào bộ nhớ với key 'tasks'
```

```dart
Future<void> _loadTasks() async {
  final prefs = await SharedPreferences.getInstance();
  final String? data = prefs.getString('tasks');
  if (data != null) {
    try {
      final List decoded = jsonDecode(data);
      setState(() {
        _tasks.clear();
        _tasks.addAll(decoded.map((e) => Map<String, dynamic>.from(e)));
      });
      _sortTasks();
    } catch (e) {
      await _clearAllData();
    }
  }
}
```

**Giải thích:**
1. **`String?`**: Dấu `?` nghĩa là có thể null (không có giá trị)
2. **`prefs.getString('tasks')`**: Lấy chuỗi JSON đã lưu
3. **`if (data != null)`**: Kiểm tra có dữ liệu không
4. **`jsonDecode(data)`**: Chuyển chuỗi JSON thành List
5. **`try-catch`**: Bắt lỗi nếu dữ liệu bị hỏng
6. **`_tasks.clear()`**: Xóa hết task cũ
7. **`_tasks.addAll(...)`**: Thêm tất cả task mới vào

### 📌 Phần 4: Thêm Task

```dart
void _addTask() async {
  final text = _controller.text.trim();
  if (text.isEmpty) return;

  final deadline = await _pickDeadline();
  if (deadline == null) return;

  final color = _taskColors[random.nextInt(_taskColors.length)];
  final id = random.nextInt(999999);

  setState(() {
    _tasks.add({
      'id': id,
      'title': text,
      'done': false,
      'color': color.value,
      'createdAt': DateTime.now().toIso8601String(),
      'deadline': deadline.toIso8601String(),
    });
    _controller.clear();
    _sortTasks();
  });

  await _notif.scheduleNotification(id, text, deadline);
  _saveTasks();
}
```

**Giải thích từng bước:**

1. **Lấy text từ ô nhập:**
   ```dart
   final text = _controller.text.trim();
   ```
   - `_controller.text`: Lấy text
   - `.trim()`: Xóa khoảng trắng đầu/cuối

2. **Kiểm tra rỗng:**
   ```dart
   if (text.isEmpty) return;
   ```
   - Nếu rỗng → thoát hàm

3. **Chọn deadline:**
   ```dart
   final deadline = await _pickDeadline();
   if (deadline == null) return;
   ```
   - Hiện dialog chọn ngày/giờ
   - Nếu user hủy → thoát

4. **Tạo màu và ID ngẫu nhiên:**
   ```dart
   final color = _taskColors[random.nextInt(_taskColors.length)];
   final id = random.nextInt(999999);
   ```
   - `random.nextInt(8)`: Số ngẫu nhiên từ 0-7
   - `_taskColors[...]`: Lấy màu tại vị trí đó

5. **Thêm task vào list:**
   ```dart
   setState(() {
     _tasks.add({...});
   });
   ```
   - Phải dùng `setState()` để Flutter vẽ lại giao diện

6. **Lên lịch thông báo:**
   ```dart
   await _notif.scheduleNotification(id, text, deadline);
   ```

7. **Lưu vào bộ nhớ:**
   ```dart
   _saveTasks();
   ```

### 📌 Phần 5: Chọn Ngày Giờ

```dart
Future<DateTime?> _pickDeadline() async {
  if (!mounted) return null;

  final now = DateTime.now();
  final pickedDate = await showDatePicker(
    context: context,
    initialDate: now,
    firstDate: now,
    lastDate: DateTime(now.year + 2),
  );
  if (pickedDate == null) return null;

  if (!mounted) return null;

  final pickedTime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
  );
  if (pickedTime == null) return null;

  return DateTime(
    pickedDate.year,
    pickedDate.month,
    pickedDate.day,
    pickedTime.hour,
    pickedTime.minute,
  );
}
```

**Giải thích:**
- **`mounted`**: Kiểm tra widget còn tồn tại không
- **`showDatePicker()`**: Hiện dialog chọn ngày
  - `initialDate`: Ngày mặc định
  - `firstDate`: Ngày sớm nhất có thể chọn
  - `lastDate`: Ngày muộn nhất có thể chọn
- **`showTimePicker()`**: Hiện dialog chọn giờ
- **`DateTime(...)`**: Ghép ngày + giờ thành 1 DateTime

### 📌 Phần 6: Toggle Done (Đánh dấu hoàn thành)

```dart
void _toggleDone(int index) {
  setState(() {
    _tasks[index]['done'] = !_tasks[index]['done'];
  });
  _saveTasks();
}
```

**Giải thích:**
- **`!`**: Toán tử NOT (đảo ngược)
  - `true` → `false`
  - `false` → `true`
- **`_tasks[index]['done']`**: Lấy giá trị done của task tại vị trí index
- **`setState()`**: Báo Flutter vẽ lại

**Ví dụ:**
```dart
// Task ban đầu
task = {'done': false}

// Sau khi toggle
task = {'done': true}

// Toggle lại
task = {'done': false}
```

### 📌 Phần 7: Build UI (Vẽ Giao Diện)

```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF667eea),
            Color(0xFF764ba2),
            Color(0xFFF093FB),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildInputSection(),
            const SizedBox(height: 20),
            Expanded(child: _buildTaskList()),
          ],
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(...),
  );
}
```

**Cấu trúc Widget Tree:**
```
Scaffold (Khung app)
└── body: Container (Hộp chứa)
    └── decoration: BoxDecoration (Trang trí - gradient)
    └── child: SafeArea (Vùng an toàn)
        └── child: Column (Cột dọc)
            ├── _buildHeader() (Tiêu đề)
            ├── _buildInputSection() (Ô nhập)
            ├── SizedBox (Khoảng trống)
            └── Expanded (Chiếm hết không gian còn lại)
                └── _buildTaskList() (Danh sách task)
```

**Giải thích các Widget:**

1. **Scaffold**: Khung cơ bản của app (có AppBar, Body, FAB)
2. **Container**: Hộp chứa, có thể trang trí
3. **BoxDecoration**: Trang trí (màu, gradient, border, shadow)
4. **LinearGradient**: Gradient tuyến tính (từ màu này sang màu khác)
5. **SafeArea**: Tránh vùng notch, status bar
6. **Column**: Xếp widget theo chiều dọc
7. **Expanded**: Chiếm hết không gian còn lại

### 📌 Phần 8: ListView.builder (Danh Sách)

```dart
return ListView.builder(
  padding: const EdgeInsets.all(16),
  itemCount: _tasks.length,
  itemBuilder: (context, index) {
    final task = Map<String, dynamic>.from(_tasks[index]);
    // ...
    return Dismissible(
      key: Key('task_$taskId'),
      onDismissed: (direction) {
        setState(() {
          _tasks.removeWhere((t) => t['id'] == taskId);
        });
        // ...
      },
      child: Card(...),
    );
  },
);
```

**Giải thích:**
- **`ListView.builder`**: Tạo danh sách hiệu quả (chỉ vẽ item hiển thị)
- **`itemCount`**: Số lượng item
- **`itemBuilder`**: Hàm tạo mỗi item
  - `context`: Thông tin về vị trí widget
  - `index`: Vị trí item (0, 1, 2, ...)

**So sánh ListView vs ListView.builder:**

```dart
// ListView - Tạo tất cả item ngay (chậm nếu nhiều)
ListView(
  children: [
    Card(child: Text('Task 1')),
    Card(child: Text('Task 2')),
    Card(child: Text('Task 3')),
    // ... 1000 items
  ],
)

// ListView.builder - Chỉ tạo item hiển thị (nhanh)
ListView.builder(
  itemCount: 1000,
  itemBuilder: (context, index) {
    return Card(child: Text('Task ${index + 1}'));
  },
)
```

### 📌 Phần 9: Dismissible (Vuốt để xóa)

```dart
Dismissible(
  key: Key('task_$taskId'),
  direction: DismissDirection.endToStart,
  onDismissed: (direction) {
    setState(() {
      _tasks.removeWhere((t) => t['id'] == taskId);
    });
    _notif.cancelNotification(task['id']);
    _saveTasks();
    // Show snackbar...
  },
  background: Container(...), // Nền khi vuốt
  child: Card(...), // Nội dung
)
```

**Giải thích:**
- **`Dismissible`**: Widget có thể vuốt để xóa
- **`key`**: ID duy nhất cho mỗi item (BẮT BUỘC!)
- **`direction`**: Hướng vuốt
  - `endToStart`: Vuốt từ phải sang trái
  - `startToEnd`: Vuốt từ trái sang phải
  - `horizontal`: Cả 2 hướng
- **`onDismissed`**: Hàm chạy khi vuốt xong
- **`background`**: Widget hiện khi đang vuốt
- **`child`**: Nội dung chính

**Tại sao cần Key duy nhất?**
```dart
// SAI - Dùng title (có thể trùng)
key: Key(task['title']) // ❌ Nếu 2 task cùng tên → lỗi!

// ĐÚNG - Dùng ID (luôn duy nhất)
key: Key('task_${task['id']}') // ✅ Mỗi task có ID riêng
```

### 📌 Phần 10: Các Khái Niệm Quan Trọng

#### 🔸 const vs final

```dart
// final - Gán 1 lần, không thể gán lại
final String name = 'John';
name = 'Jane'; // ❌ LỖI!

final List<int> numbers = [1, 2, 3];
numbers.add(4); // ✅ OK - Nội dung có thể thay đổi
numbers = [5, 6]; // ❌ LỖI - Không thể gán lại

// const - Hằng số compile-time (không đổi hoàn toàn)
const String appName = 'To-Do App';
const List<int> fixedNumbers = [1, 2, 3];
fixedNumbers.add(4); // ❌ LỖI - Không thể thay đổi
```

**Khi nào dùng const?**
- Giá trị không bao giờ thay đổi
- Tiết kiệm bộ nhớ (Flutter tái sử dụng)

```dart
// Không dùng const
Container(
  padding: EdgeInsets.all(16), // Tạo mới mỗi lần build
)

// Dùng const
Container(
  padding: const EdgeInsets.all(16), // Tạo 1 lần, tái sử dụng
)
```

#### 🔸 ? và ! (Null Safety)

```dart
// ? - Có thể null
String? name; // Có thể là String hoặc null
name = 'John'; // OK
name = null;   // OK

// ! - Chắc chắn không null
String? maybeName = getName();
print(maybeName!.length); // ! báo "tôi chắc nó không null"
// Nếu null → crash!

// ?? - Giá trị mặc định nếu null
String? name = null;
String displayName = name ?? 'Guest'; // Nếu name null → dùng 'Guest'
print(displayName); // In ra: Guest
```

#### 🔸 Arrow Function (=>)

```dart
// Cách viết thông thường
void sayHello() {
  print('Hello');
}

// Arrow function (ngắn gọn hơn)
void sayHello() => print('Hello');

// Với tham số
int add(int a, int b) => a + b;

// Trong widget
Widget build(BuildContext context) => Scaffold(
  body: Text('Hello'),
);
```

**Quy tắc:** Chỉ dùng `=>` khi có 1 dòng code duy nhất.

#### 🔸 Underscore (_) - Private

```dart
// Không có _ - Public (dùng được ở mọi nơi)
class MyClass {
  String publicVariable = 'Hello';
  void publicMethod() {}
}

// Có _ - Private (chỉ dùng trong file này)
class MyClass {
  String _privateVariable = 'Secret';
  void _privateMethod() {}
}

// Trong file khác
MyClass obj = MyClass();
print(obj.publicVariable); // ✅ OK
print(obj._privateVariable); // ❌ LỖI - Không truy cập được
```

---

## 8. LUỒNG HOẠT ĐỘNG CỦA APP

### 🔄 Khi Mở App:

```
1. main() chạy
   ↓
2. Khởi tạo Flutter, timezone, notification
   ↓
3. runApp(MyApp())
   ↓
4. MyApp.build() → Tạo MaterialApp
   ↓
5. MaterialApp hiển thị TodoPage
   ↓
6. TodoPage.createState() → Tạo _TodoPageState
   ↓
7. _TodoPageState.initState() → Chạy _loadTasks()
   ↓
8. _loadTasks() → Tải dữ liệu từ SharedPreferences
   ↓
9. setState() → Cập nhật _tasks
   ↓
10. build() → Vẽ giao diện với dữ liệu mới
```

### 🔄 Khi Thêm Task:

```
1. User nhập text và nhấn nút
   ↓
2. _addTask() được gọi
   ↓
3. Hiện DatePicker → User chọn ngày
   ↓
4. Hiện TimePicker → User chọn giờ
   ↓
5. Tạo task mới với ID, màu ngẫu nhiên
   ↓
6. setState(() { _tasks.add(newTask) })
   ↓
7. Flutter gọi build() → Vẽ lại giao diện
   ↓
8. ListView.builder tạo item mới
   ↓
9. Lên lịch thông báo
   ↓
10. Lưu vào SharedPreferences
```

### 🔄 Khi Vuốt Xóa Task:

```
1. User vuốt task từ phải sang trái
   ↓
2. Dismissible bắt đầu animation
   ↓
3. onDismissed() được gọi
   ↓
4. setState(() { _tasks.removeWhere(...) })
   ↓
5. Hủy thông báo
   ↓
6. Lưu vào SharedPreferences
   ↓
7. Hiện SnackBar với nút UNDO
   ↓
8. Flutter gọi build() → Vẽ lại (task đã mất)
```

---

## 9. CÁC WIDGET THƯỜNG DÙNG

### 📦 Layout Widgets (Bố cục)

```dart
// Column - Xếp dọc
Column(
  children: [
    Text('Item 1'),
    Text('Item 2'),
    Text('Item 3'),
  ],
)

// Row - Xếp ngang
Row(
  children: [
    Icon(Icons.star),
    Text('Rating'),
  ],
)

// Stack - Chồng lên nhau
Stack(
  children: [
    Image.network('background.jpg'),
    Text('Overlay text'),
  ],
)

// Container - Hộp chứa vạn năng
Container(
  width: 100,
  height: 100,
  color: Colors.blue,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.all(8),
  child: Text('Hello'),
)

// Expanded - Chiếm hết không gian
Row(
  children: [
    Text('Left'),
    Expanded(child: Text('Middle - chiếm hết')),
    Text('Right'),
  ],
)
```

### 🎨 UI Widgets (Giao diện)

```dart
// Text - Chữ
Text(
  'Hello World',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
)

// Button - Nút bấm
ElevatedButton(
  onPressed: () {
    print('Clicked!');
  },
  child: Text('Click Me'),
)

// TextField - Ô nhập liệu
TextField(
  controller: _controller,
  decoration: InputDecoration(
    hintText: 'Enter text...',
    border: OutlineInputBorder(),
  ),
)

// Card - Thẻ
Card(
  elevation: 4, // Độ cao (shadow)
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Card content'),
  ),
)

// Icon - Biểu tượng
Icon(
  Icons.favorite,
  color: Colors.red,
  size: 32,
)
```

---

## 10. TÓM TẮT QUAN TRỌNG

### ✅ Những Điều Cần Nhớ:

1. **Mọi thứ đều là Widget** - Text, Button, Layout, v.v.

2. **StatelessWidget** = Không đổi (Logo, Icon)
   **StatefulWidget** = Có thể đổi (List, Counter)

3. **setState()** = Báo Flutter vẽ lại giao diện

4. **async/await** = Chờ đợi tác vụ hoàn thành

5. **@override** = Viết lại phương thức của class cha

6. **final** = Gán 1 lần, nội dung có thể đổi
   **const** = Hằng số, không đổi hoàn toàn

7. **?** = Có thể null
   **!** = Chắc chắn không null

8. **_** = Private (chỉ dùng trong file)

9. **Key** = ID duy nhất cho widget (quan trọng với List)

10. **BuildContext** = Thông tin về vị trí widget trong tree

---

## 11. HỌC THÊM

### 📚 Tài Liệu Chính Thức:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Widget Catalog](https://docs.flutter.dev/ui/widgets)

### 🎥 Video Tutorials:
- [Flutter Official YouTube](https://www.youtube.com/c/flutterdev)
- [The Net Ninja - Flutter Tutorial](https://www.youtube.com/playlist?list=PL4cUxeGkcC9jLYyp2Aoh6hcWuxFDX6PBJ)

### 💡 Tips Học Flutter:

1. **Bắt đầu từ Widget cơ bản** - Text, Container, Column, Row
2. **Thực hành nhiều** - Code mỗi ngày
3. **Đọc error message** - Flutter báo lỗi rất chi tiết
4. **Dùng Hot Reload** - Thay đổi code và xem ngay (Ctrl+S)
5. **Tham gia cộng đồng** - Flutter Vietnam, Stack Overflow

---

## 12. DEBUGGING (GỠ LỖI)

### 🐛 Lỗi Thường Gặp:

#### 1. "setState() called after dispose()"
**Nguyên nhân:** Gọi setState() khi widget đã bị xóa
**Giải pháp:**
```dart
if (mounted) {
  setState(() {
    // Update state
  });
}
```

#### 2. "A dismissed Dismissible widget is still part of the tree"
**Nguyên nhân:** Không xóa item khỏi list trong onDismissed
**Giải pháp:**
```dart
onDismissed: (direction) {
  setState(() {
    _tasks.removeWhere((t) => t['id'] == taskId);
  });
}
```

#### 3. "RenderBox was not laid out"
**Nguyên nhân:** Widget không có kích thước xác định
**Giải pháp:** Dùng Expanded, Flexible, hoặc set width/height

#### 4. "Don't use BuildContext across async gaps"
**Nguyên nhân:** Dùng context sau await
**Giải pháp:**
```dart
if (!mounted) return;
// Dùng context ở đây
```

---

## 🎉 KẾT LUẬN

Bạn đã học được:
- ✅ Cách Flutter hoạt động
- ✅ Class, Widget, State
- ✅ Async/Await, Future
- ✅ ListView, Dismissible
- ✅ SharedPreferences
- ✅ Notification

**Bước tiếp theo:**
1. Thử thay đổi màu sắc, font chữ
2. Thêm tính năng mới (edit task, search)
3. Học về Navigation (chuyển trang)
4. Học về State Management (Provider, Riverpod)

**Chúc bạn học Flutter vui vẻ! 🚀**

---

*Tài liệu này được tạo để giúp người mới bắt đầu hiểu Flutter một cách dễ dàng nhất.*


