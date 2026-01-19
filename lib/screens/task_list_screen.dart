import 'package:flutter/material.dart';
import '../widgets/animated_scale_button.dart';
import 'add_edit_task_screen.dart';
import 'category_screen.dart';
import 'settings_screen.dart';

class Task {
  final String title;
  final DateTime dueDate;
  final String category;

  Task({required this.title, required this.dueDate, required this.category});
}

class TaskListScreen extends StatefulWidget {
  final bool isDark;
  final Function(bool) onToggleDark;

  const TaskListScreen({
    super.key,
    required this.isDark,
    required this.onToggleDark,
  });

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> tasks = [
    Task(title: "ซื้อของ", dueDate: DateTime.now(), category: "ส่วนตัว"),
    Task(
      title: "เขียนรายงาน",
      dueDate: DateTime.now().add(const Duration(days: 1)),
      category: "งาน",
    ),
  ];

  String searchText = "";

  Future<void> _addTask() async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() => tasks.add(result));
    }
  }

  Future<void> _editTask(Task task) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditTaskScreen(editTask: task)),
    );

    if (!mounted) return;
  }

  Future<void> _openCategory() async {
    final selected = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CategoryScreen()),
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() {
        tasks = tasks.where((t) => t.category == selected).toList();
      });
    }
  }

  Future<void> _openSettings() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          isDark: widget.isDark,
          onToggleDark: widget.onToggleDark,
        ),
      ),
    );

    if (!mounted) return;

    if (result == "clear") {
      setState(() => tasks.clear());
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = tasks
        .where((t) => t.title.contains(searchText))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("งานของฉัน")),

      floatingActionButton: AnimatedScaleButton(
        onTap: _addTask,
        child: FloatingActionButton(
          onPressed: null,
          child: const Icon(Icons.add),
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "ค้นหางาน...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                setState(() => searchText = v);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredTasks.length,
              itemBuilder: (context, i) {
                final task = filteredTasks[i];
                return Dismissible(
                  key: ValueKey(task.title + task.dueDate.toString()),
                  background: Container(
                    color: Colors.green,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.edit, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.startToEnd) {
                      await _editTask(task);
                      return false;
                    } else {
                      setState(() => tasks.remove(task));
                      return true;
                    }
                  },
                  child: Card(
                    child: ListTile(
                      title: Text(task.title),
                      subtitle: Text("หมวด: ${task.category}"),
                      trailing: Text(
                        "${task.dueDate.day}/${task.dueDate.month}",
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "งาน"),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "หมวดหมู่",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "ตั้งค่า"),
        ],
        onTap: (index) {
          if (index == 1) {
            _openCategory();
          }
          if (index == 2) {
            _openSettings();
          }
        },
      ),
    );
  }
}
