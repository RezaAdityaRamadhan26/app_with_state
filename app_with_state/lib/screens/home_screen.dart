import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/counter_model.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // gunakan watch agar widget ini rebuild saat counter berubah
    final counter = context.watch<CounterModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App (Provider)'),
        actions: [
          IconButton(
            tooltip: 'Reset semua',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<CounterModel>().reset(),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Current value:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(
              '${counter.value}',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HistoryScreen()),
                  ),
                  icon: const Icon(Icons.history),
                  label: const Text('Lihat History'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => context.read<CounterModel>().dec(),
                  icon: const Icon(Icons.remove),
                  label: const Text('Kurangi'),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<CounterModel>().inc(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
