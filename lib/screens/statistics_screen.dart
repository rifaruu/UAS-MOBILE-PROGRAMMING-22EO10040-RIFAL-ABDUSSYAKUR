import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Statistik Tugas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, provider, _) {
          final total = provider.tasks.length;
          final done = provider.tasks.where((task) => task.isDone).length;
          final pending = total - done;

          final progress = total == 0 ? 0.0 : done / total;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TOTAL
                _StatCard(
                  title: 'Total Tugas',
                  value: total.toString(),
                  color: Colors.blue,
                ),

                const SizedBox(height: 12),

                // SELESAI
                _StatCard(
                  title: 'Tugas Selesai',
                  value: done.toString(),
                  color: Colors.green,
                ),

                const SizedBox(height: 12),

                // BELUM
                _StatCard(
                  title: 'Belum Selesai',
                  value: pending.toString(),
                  color: Colors.orange,
                ),

                const SizedBox(height: 24),

                const Text(
                  'Progress',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                ),

                const SizedBox(height: 8),

                Text('${(progress * 100).toInt()}% selesai'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 16)),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
