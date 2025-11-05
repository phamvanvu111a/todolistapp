import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'dart:convert';
import 'dart:math';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  await NotificationService().init(); // 🆕 khởi tạo notification
  runApp(MyApp());
}

/// Notification helper class
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Request permissions for Android 13+ and iOS
    await _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    // Request Android 13+ notification permission
    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
      await androidPlugin.requestExactAlarmsPermission();
    }

    // Request iOS permissions
    final iosPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();

    if (iosPlugin != null) {
      await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  Future<void> scheduleNotification(int id, String title, DateTime dateTime) async {
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      'Task Reminder ⏰',
      'Deadline for "$title"',
      tz.TZDateTime.from(dateTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'todo_channel',
          'ToDo Notifications',
          channelDescription: 'Notifications for task deadlines',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }

  // Test notification - shows immediately
  Future<void> showTestNotification() async {
    await flutterLocalNotificationsPlugin.show(
      0,
      '🎉 Test Notification',
      'If you see this, notifications are working!',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'todo_channel',
          'ToDo Notifications',
          channelDescription: 'Notifications for task deadlines',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do List',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  @override
  _TodoPageState createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _tasks = [];
  final _notif = NotificationService();
  final random = Random();

  final List<Color> _taskColors = const [
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFFFFE66D),
    Color(0xFF95E1D3),
  ];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('tasks', jsonEncode(_tasks));
  }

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
        // If data is corrupted, clear it
        print('Error loading tasks: $e');
        await _clearAllData();
      }
    }
  }

  // Clear all saved data
  Future<void> _clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('tasks');
    setState(() {
      _tasks.clear();
    });
  }

  void _sortTasks() {
    _tasks.sort((a, b) {
      if (a['done'] && !b['done']) return 1;
      if (!a['done'] && b['done']) return -1;
      return DateTime.parse(a['createdAt'])
          .compareTo(DateTime.parse(b['createdAt']));
    });
  }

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

  void _toggleDone(int index) {
    setState(() {
      _tasks[index]['done'] = !_tasks[index]['done'];
    });
    _saveTasks();
  }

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
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        backgroundColor: const Color(0xFFFF6B6B),
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  '🕒 To-Do with Deadline',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              // Test notification button
              IconButton(
                onPressed: () {
                  _notif.showTestNotification();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Test notification sent!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications_active, color: Colors.white),
                tooltip: 'Test Notification',
              ),
              // Clear all data button
              IconButton(
                onPressed: () async {
                  // Show confirmation dialog
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Clear All Data?'),
                      content: const Text(
                        'This will delete all tasks and app data. This action cannot be undone.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: const Text('Clear All'),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    await _clearAllData();
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('All data cleared!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.delete_sweep, color: Colors.white),
                tooltip: 'Clear All Data',
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${_tasks.where((t) => !t['done']).length} tasks remaining',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          onSubmitted: (_) => _addTask(),
          decoration: InputDecoration(
            hintText: 'Add task and choose deadline...',
            prefixIcon: const Icon(Icons.edit_outlined, color: Color(0xFF667eea)),
            suffixIcon: IconButton(
              icon: const Icon(Icons.send, color: Color(0xFF667eea)),
              onPressed: _addTask,
            ),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList() {
    if (_tasks.isEmpty) {
      return const Center(
        child: Text('No tasks yet', style: TextStyle(color: Colors.white)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _tasks.length,
      itemBuilder: (context, index) {
        final task = Map<String, dynamic>.from(_tasks[index]); // Create a copy
        final taskColor = Color(task['color']);
        final deadline = DateTime.tryParse(task['deadline'] ?? '');

        // Use unique ID for the key instead of title
        final taskId = task['id'] ?? index;

        return Dismissible(
          key: Key('task_$taskId'),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            // Remove the task from the list
            setState(() {
              _tasks.removeWhere((t) => t['id'] == taskId);
            });

            // Cancel notification
            _notif.cancelNotification(task['id']);

            // Save to storage
            _saveTasks();

            // Show undo snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Task "${task['title']}" deleted'),
                duration: const Duration(seconds: 3),
                action: SnackBarAction(
                  label: 'UNDO',
                  onPressed: () {
                    setState(() {
                      _tasks.add(task);
                      _sortTasks();
                    });
                    _saveTasks();
                    // Reschedule notification if it had a deadline
                    if (task['deadline'] != null) {
                      final deadlineDate = DateTime.parse(task['deadline']);
                      _notif.scheduleNotification(
                        task['id'],
                        task['title'],
                        deadlineDate,
                      );
                    }
                  },
                ),
              ),
            );
          },
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.delete, color: Colors.white, size: 32),
          ),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              onTap: () => _toggleDone(index),
              leading: Icon(
                task['done']
                    ? Icons.check_circle
                    : Icons.circle_outlined,
                color: task['done'] ? taskColor : Colors.grey,
              ),
              title: Text(
                task['title'],
                style: TextStyle(
                  decoration: task['done']
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              subtitle: Text(
                deadline != null
                    ? 'Deadline: ${deadline.day}/${deadline.month} ${deadline.hour}:${deadline.minute.toString().padLeft(2, '0')}'
                    : '',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              trailing: Container(
                width: 8,
                height: 40,
                decoration: BoxDecoration(
                  color: taskColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
