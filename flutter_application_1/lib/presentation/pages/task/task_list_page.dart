import 'package:flutter/material.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../../widget/task_card.dart';
import '../../../design_system/app_colors.dart';
import 'task_detail_page.dart';
import 'task_add_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  final controller = TaskController();
  late Future<List<Task>> tasks;

  @override
  void initState() {
    super.initState();
    tasks = controller.getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Daftar Tugas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TaskAddPage()),
          );
          if (result == true) {
            setState(() {
              tasks = controller.getTasks();
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Task>>(
        future: tasks,
        builder: (c, s) {
          if (s.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (s.hasError) {
            return Center(child: Text(s.error.toString()));
          }

          final data = s.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (_, i) {
              final t = data[i];
              return TaskCard(
                title: t.title,
                course: t.course,
                deadline: t.deadline,
                status: t.status,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TaskDetailPage(task: t),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
