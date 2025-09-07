import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/counter_model.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CounterModel>();
    final hist = model.history;

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            tooltip: 'Clear history',
            icon: const Icon(Icons.delete_forever),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Hapus history?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                    TextButton(
                      onPressed: () {
                        context.read<CounterModel>().clearHistory();
                        Navigator.pop(context);
                      },
                      child: const Text('Hapus'),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: hist.isEmpty
          ? const Center(child: Text('Belum ada riwayat. Tekan + untuk menambah.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: hist.length,
              itemBuilder: (context, index) {
                final displayIndex = index + 1;
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('$displayIndex')),
                    title: Text('Value: ${hist[index]}'),
                    subtitle: Text('Step #$displayIndex'),
                  ),
                );
              },
            ),
    );
  }
}
