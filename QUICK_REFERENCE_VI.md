# 📋 Tài Liệu Tham Khảo Nhanh Flutter

## 🎯 Các Từ Khóa Quan Trọng

| Từ Khóa | Nghĩa | Ví Dụ |
|---------|-------|-------|
| `class` | Lớp (bản thiết kế) | `class Car { }` |
| `extends` | Kế thừa | `class Dog extends Animal` |
| `@override` | Ghi đè phương thức | `@override void build()` |
| `final` | Gán 1 lần | `final String name = 'John';` |
| `const` | Hằng số | `const int maxAge = 100;` |
| `async` | Hàm bất đồng bộ | `Future<void> loadData() async` |
| `await` | Chờ đợi | `await Future.delayed(...)` |
| `setState()` | Cập nhật giao diện | `setState(() { count++; })` |
| `?` | Có thể null | `String? name;` |
| `!` | Chắc chắn không null | `name!.length` |
| `??` | Giá trị mặc định | `name ?? 'Guest'` |
| `=>` | Arrow function | `int add(a, b) => a + b;` |
| `_` | Private | `String _secret;` |

---

## 🧩 Widget Cơ Bản

### Layout (Bố cục)

```dart
// Xếp dọc
Column(
  children: [Widget1, Widget2],
)

// Xếp ngang
Row(
  children: [Widget1, Widget2],
)

// Chồng lên nhau
Stack(
  children: [Background, Foreground],
)

// Hộp chứa
Container(
  width: 100,
  height: 100,
  color: Colors.blue,
  padding: EdgeInsets.all(16),
  child: Text('Hello'),
)

// Chiếm hết không gian
Expanded(
  child: Text('Chiếm hết'),
)

// Khoảng trống
SizedBox(height: 20, width: 20)

// Padding (khoảng cách bên trong)
Padding(
  padding: EdgeInsets.all(16),
  child: Text('Padded'),
)
```

### UI Elements (Thành phần giao diện)

```dart
// Chữ
Text(
  'Hello',
  style: TextStyle(fontSize: 20, color: Colors.blue),
)

// Nút bấm
ElevatedButton(
  onPressed: () { print('Clicked'); },
  child: Text('Click'),
)

// Ô nhập liệu
TextField(
  decoration: InputDecoration(hintText: 'Enter...'),
)

// Icon
Icon(Icons.favorite, color: Colors.red, size: 32)

// Hình ảnh
Image.network('https://example.com/image.jpg')
Image.asset('assets/logo.png')

// Thẻ
Card(
  elevation: 4,
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Card'),
  ),
)

// Nút tròn
FloatingActionButton(
  onPressed: () {},
  child: Icon(Icons.add),
)
```

### Danh Sách

```dart
// ListView cơ bản
ListView(
  children: [
    ListTile(title: Text('Item 1')),
    ListTile(title: Text('Item 2')),
  ],
)

// ListView.builder (hiệu quả hơn)
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
)

// GridView (lưới)
GridView.count(
  crossAxisCount: 2, // 2 cột
  children: [
    Card(child: Text('1')),
    Card(child: Text('2')),
  ],
)
```

---

## 🎨 Màu Sắc & Styling

```dart
// Màu cơ bản
Colors.red
Colors.blue
Colors.green

// Màu tùy chỉnh (ARGB)
Color(0xFFFF6B6B)  // FF = opacity, FF6B6B = RGB

// Gradient
BoxDecoration(
  gradient: LinearGradient(
    colors: [Colors.blue, Colors.purple],
  ),
)

// Shadow
BoxDecoration(
  boxShadow: [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 10,
      offset: Offset(0, 4),
    ),
  ],
)

// Border radius (bo góc)
BorderRadius.circular(15)

// TextStyle
TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: Colors.white,
  letterSpacing: 1.2,
)
```

---

## 📦 Kiểu Dữ Liệu

```dart
// String (chuỗi)
String name = 'John';
String greeting = 'Hello $name'; // Hello John

// int (số nguyên)
int age = 25;

// double (số thực)
double price = 19.99;

// bool (đúng/sai)
bool isActive = true;

// List (mảng)
List<String> fruits = ['Apple', 'Banana', 'Orange'];
fruits.add('Mango');
fruits.remove('Apple');
print(fruits[0]); // Banana

// Map (object)
Map<String, dynamic> person = {
  'name': 'John',
  'age': 25,
  'isStudent': true,
};
print(person['name']); // John

// DateTime (ngày giờ)
DateTime now = DateTime.now();
DateTime birthday = DateTime(2000, 5, 15);
String formatted = now.toIso8601String();
```

---

## 🔄 Vòng Lặp & Điều Kiện

```dart
// If-else
if (age >= 18) {
  print('Adult');
} else {
  print('Minor');
}

// Ternary operator
String status = age >= 18 ? 'Adult' : 'Minor';

// For loop
for (int i = 0; i < 5; i++) {
  print(i); // 0, 1, 2, 3, 4
}

// For-in loop
List<String> names = ['John', 'Jane', 'Bob'];
for (String name in names) {
  print(name);
}

// While loop
int count = 0;
while (count < 5) {
  print(count);
  count++;
}

// Switch
switch (status) {
  case 'active':
    print('User is active');
    break;
  case 'inactive':
    print('User is inactive');
    break;
  default:
    print('Unknown status');
}
```

---

## 🛠️ Hàm (Functions)

```dart
// Hàm cơ bản
void sayHello() {
  print('Hello');
}

// Hàm có tham số
void greet(String name) {
  print('Hello $name');
}

// Hàm trả về giá trị
int add(int a, int b) {
  return a + b;
}

// Arrow function
int multiply(int a, int b) => a * b;

// Tham số tùy chọn
void printInfo(String name, [int? age]) {
  print('Name: $name, Age: ${age ?? 'Unknown'}');
}

// Named parameters
void createUser({required String name, int age = 18}) {
  print('$name is $age years old');
}
createUser(name: 'John', age: 25);

// Async function
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data loaded';
}
```

---

## 💾 Lưu Trữ Dữ Liệu

```dart
// SharedPreferences (lưu đơn giản)
import 'package:shared_preferences/shared_preferences.dart';

// Lưu
final prefs = await SharedPreferences.getInstance();
await prefs.setString('username', 'John');
await prefs.setInt('age', 25);
await prefs.setBool('isLoggedIn', true);

// Đọc
String? username = prefs.getString('username');
int? age = prefs.getInt('age');
bool? isLoggedIn = prefs.getBool('isLoggedIn');

// Xóa
await prefs.remove('username');
await prefs.clear(); // Xóa tất cả

// JSON
import 'dart:convert';

// Object → JSON string
Map<String, dynamic> user = {'name': 'John', 'age': 25};
String jsonString = jsonEncode(user);
// {"name":"John","age":25}

// JSON string → Object
String json = '{"name":"John","age":25}';
Map<String, dynamic> decoded = jsonDecode(json);
print(decoded['name']); // John
```

---

## 🔔 Navigation (Chuyển Trang)

```dart
// Chuyển sang trang mới
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondPage()),
);

// Quay lại trang trước
Navigator.pop(context);

// Chuyển và xóa trang cũ
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => HomePage()),
);

// Chuyển với tên route
Navigator.pushNamed(context, '/settings');
```

---

## 🎯 StatefulWidget Template

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // Biến state
  int counter = 0;
  
  @override
  void initState() {
    super.initState();
    // Chạy 1 lần khi widget được tạo
  }
  
  @override
  void dispose() {
    // Dọn dẹp khi widget bị xóa
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Counter: $counter'),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
              },
              child: Text('Increase'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🐛 Debug & Print

```dart
// In ra console
print('Hello World');
print('Value: $counter');

// Debug print (chỉ chạy ở debug mode)
debugPrint('Debug message');

// Assert (kiểm tra điều kiện)
assert(age >= 0, 'Age must be positive');

// Try-catch (bắt lỗi)
try {
  int result = 10 ~/ 0; // Chia cho 0
} catch (e) {
  print('Error: $e');
} finally {
  print('Always runs');
}
```

---

## ⚡ Hot Tips

1. **Hot Reload**: `Ctrl + S` hoặc `r` trong terminal
2. **Hot Restart**: `Shift + Ctrl + F5` hoặc `R` trong terminal
3. **Format code**: `Shift + Alt + F`
4. **Xem widget tree**: Flutter Inspector trong VS Code
5. **Dùng const**: Tiết kiệm bộ nhớ và tăng hiệu suất

```dart
// Không dùng const
Container(padding: EdgeInsets.all(16))

// Dùng const (tốt hơn)
Container(padding: const EdgeInsets.all(16))
```

---

## 📚 Packages Phổ Biến

```yaml
dependencies:
  # HTTP requests
  http: ^1.1.0
  
  # State management
  provider: ^6.1.1
  riverpod: ^2.4.9
  
  # Local storage
  shared_preferences: ^2.2.2
  sqflite: ^2.3.0
  
  # Notifications
  flutter_local_notifications: ^17.0.0
  
  # Images
  cached_network_image: ^3.3.0
  image_picker: ^1.0.5
  
  # UI
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.9
```

---

**Chúc bạn code Flutter vui vẻ! 🚀**

