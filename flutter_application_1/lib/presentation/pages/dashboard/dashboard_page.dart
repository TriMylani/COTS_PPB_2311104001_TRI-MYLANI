import 'package:flutter/material.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import '../../widget/task_card.dart';
import '../../../design_system/app_colors.dart';
import '../../../design_system/app_spacing.dart';
import '../../../design_system/app_typography.dart';
import '../task/task_list_page.dart';
import '../task/task_add_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FutureBuilder<List<Task>>(
            future: tasks,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final data = snapshot.data ?? [];
              final selesai =
                  data.where((e) => e.status == 'SELESAI').length;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tugas Besar', style: AppTypography.title),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TaskListPage(),
                            ),
                          );
                        },
                        child: const Text('Daftar Tugas'),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.md),

                  /// SUMMARY
                  Row(
                    children: [
                      _SummaryCard(
                        title: 'Total Tugas',
                        value: data.length.toString(),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _SummaryCard(
                        title: 'Selesai',
                        value: selesai.toString(),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  Text('Tugas Terdekat', style: AppTypography.section),
                  const SizedBox(height: AppSpacing.sm),

                  /// LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (_, i) {
                        final t = data[i];
                        return TaskCard(
                          title: t.title,
                          course: t.course,
                          deadline: t.deadline,
                          status: t.status,
                          onTap: () {},
                        );
                      },
                    ),
                  ),

                  /// BUTTON TAMBAH
                  SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2F6BFF), // Biru
                      foregroundColor: Colors.white, // Teks putih
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Tambah Tugas',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// CARD SUMMARY
class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.caption),
            const SizedBox(height: 8),
            Text(value, style: AppTypography.title),
          ],
        ),
      ),
    );
  }
}
