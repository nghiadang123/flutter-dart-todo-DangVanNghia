import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  // Danh sách để lưu trữ các task
  List<String> tasks = [];
  
  // Controller để quản lý TextField
  TextEditingController taskController = TextEditingController();

  // Hàm thêm task mới
  void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(taskController.text);
        taskController.clear(); // Xóa text sau khi thêm
      });
    }
  }

  // Hàm xóa task
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // TextField để nhập task
            TextField(
              controller: taskController,
              decoration: const InputDecoration(
                hintText: 'Nhập task mới...',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) => addTask(), // Thêm khi nhấn Enter
            ),
            const SizedBox(height: 16),
            
            // Button Add
            ElevatedButton(
              onPressed: addTask,
              child: const Text('Add'),
            ),
            const SizedBox(height: 20),
            
            // Danh sách hiển thị tasks
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(tasks[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteTask(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
