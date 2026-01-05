import 'package:flutter/material.dart';
import '../../../models/task_model.dart';
import '../../../design_system/app_spacing.dart';

class TaskDetailPage extends StatefulWidget {
  final Task task;

  const TaskDetailPage({super.key, required this.task});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late bool isDone;
  late String status;

  @override
  void initState() {
    super.initState();
    isDone = widget.task.isDone;
    status = widget.task.status;
  }

  void _toggleStatus() {
    setState(() {
      isDone = !isDone;
      status = isDone ? 'SELESAI' : 'BERJALAN';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// STATUS (BISA DIKLIK)
            InkWell(
              onTap: _toggleStatus,
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Icon(
                    isDone
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isDone ? Colors.green : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Status: $status',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: isDone ? Colors.green : Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.edit, size: 16),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            /// JUDUL
            Text(
              widget.task.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),

            /// MATA KULIAH
            Text('Mata Kuliah: ${widget.task.course}'),
            const SizedBox(height: AppSpacing.sm),

            /// DEADLINE
            Text('Deadline: ${widget.task.deadline}'),

            const SizedBox(height: AppSpacing.lg),

            /// CATATAN
            Text(
              'Catatan',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.task.note.isNotEmpty
                    ? widget.task.note
                    : 'Tidak ada catatan',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
