import 'package:flutter/material.dart';
import '../../design_system/app_colors.dart';
import '../../design_system/app_spacing.dart';
import '../../design_system/app_typography.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String course;
  final String deadline;
  final String status;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.title,
    required this.course,
    required this.deadline,
    required this.status,
    required this.onTap,

  
  });

  @override
  Widget build(BuildContext context) {
    final isDone = status == 'SELESAI';

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            /// LEFT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.section),
                  const SizedBox(height: 4),
                  Text(course, style: AppTypography.caption),
                  const SizedBox(height: 6),
                  Text('Deadline: $deadline',
                      style: AppTypography.caption),
                ],
              ),
            ),

            /// STATUS
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: (isDone
                        ? AppColors.success
                        : AppColors.primary)
                    .withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isDone ? 'Selesai' : 'Berjalan',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isDone
                      ? AppColors.success
                      : AppColors.primary,
                ),
              ),
            ),

            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
      ),
    );
  }
}
