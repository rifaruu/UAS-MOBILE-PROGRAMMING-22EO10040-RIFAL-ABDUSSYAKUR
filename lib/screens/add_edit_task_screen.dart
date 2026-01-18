import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Task? task;

  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  String _category = 'Kuliah';
  String _priority = 'Medium';
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();

    // MODE EDIT
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descController.text = widget.task!.description ?? '';
      _category = widget.task!.category;
      _priority = widget.task!.priority;
      _deadline = widget.task!.deadline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.task == null ? 'Tambah Tugas' : 'Edit Tugas',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // JUDUL
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Judul wajib diisi' : null,
              ),

              const SizedBox(height: 16),

              // DESKRIPSI
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // KATEGORI
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Kuliah', child: Text('Kuliah')),
                  DropdownMenuItem(value: 'Pribadi', child: Text('Pribadi')),
                  DropdownMenuItem(value: 'Proyek', child: Text('Proyek')),
                ],
                onChanged: (value) {
                  setState(() => _category = value!);
                },
              ),

              const SizedBox(height: 16),

              // PRIORITAS
              DropdownButtonFormField<String>(
                value: _priority,
                decoration: const InputDecoration(
                  labelText: 'Prioritas',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Low', child: Text('Low')),
                  DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                  DropdownMenuItem(value: 'High', child: Text('High')),
                ],
                onChanged: (value) {
                  setState(() => _priority = value!);
                },
              ),

              const SizedBox(height: 16),

              // DEADLINE
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _deadline ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );

                  if (picked != null) {
                    setState(() => _deadline = picked);
                  }
                },
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  _deadline == null
                      ? 'Pilih Deadline'
                      : 'Deadline: ${_deadline!.day}/${_deadline!.month}/${_deadline!.year}',
                ),
              ),

              const SizedBox(height: 24),

              // SIMPAN
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final provider = context.read<TaskProvider>();

                    if (widget.task == null) {
                      // ADD
                      await provider.addTask(
                        title: _titleController.text,
                        description: _descController.text,
                        category: _category,
                        priority: _priority,
                        deadline: _deadline,
                      );
                    } else {
                      // EDIT
                      await provider.updateTask(
                        widget.task!.copyWith(
                          title: _titleController.text,
                          description: _descController.text,
                          category: _category,
                          priority: _priority,
                          deadline: _deadline,
                        ),
                      );
                    }

                    if (mounted) Navigator.pop(context);
                  }
                },
                child: const Text(
                  'Simpan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
