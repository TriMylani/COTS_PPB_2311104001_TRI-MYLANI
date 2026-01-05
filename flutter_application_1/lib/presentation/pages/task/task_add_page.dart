import 'package:flutter/material.dart';
import '../../../design_system/app_colors.dart';
import '../../../design_system/app_spacing.dart';
import '../../../design_system/app_typography.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  String? selectedCourse;
  DateTime? selectedDate;
  bool isDone = false;

  final courses = [
    'Pemrograman Mobile',
    'Basis Data',
    'Rekayasa Perangkat Lunak',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: AppColors.text),
        title: Text('Tambah Tugas', style: AppTypography.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            /// CARD FORM
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  border: Border.all(color: AppColors.border),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// JUDUL TUGAS
                      Text('Judul Tugas', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          hintText: 'Masukkan judul tugas',
                          errorText: _titleController.text.isEmpty
                              ? 'Judul tugas wajib diisi'
                              : null,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.md),

                      /// MATA KULIAH
                      Text('Mata Kuliah', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        value: selectedCourse,
                        hint: const Text('Pilih mata kuliah'),
                        items: courses
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: Text(e),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedCourse = value;
                          });
                        },
                      ),

                      const SizedBox(height: AppSpacing.md),

                      /// DEADLINE
                      Text('Deadline', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      TextField(
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: selectedDate == null
                              ? 'Pilih tanggal'
                              : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          suffixIcon: const Icon(Icons.calendar_today),
                        ),
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() {
                              selectedDate = date;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: AppSpacing.sm),

                      /// CHECKBOX
                      CheckboxListTile(
                        value: isDone,
                        onChanged: (v) {
                          setState(() {
                            isDone = v ?? false;
                          });
                        },
                        title: const Text('Tugas sudah selesai'),
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                      ),

                      const SizedBox(height: AppSpacing.md),

                      /// CATATAN
                      Text('Catatan', style: AppTypography.caption),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _noteController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Catatan tambahan (opsional)',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            /// BUTTON
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, true);
                    },
                    child: const Text('Simpan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
