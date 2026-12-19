import 'package:flutter/material.dart';

import '../../model/tugas.dart';

/// Kartu satu tugas: ketuk untuk membuka detail, centang untuk mengubah status.
class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;
  final VoidCallback onBuka;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbah,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(tugas.judul),
        subtitle: Text(tugas.selesai ? 'Selesai' : 'Belum selesai'),
        onTap: onBuka,
        trailing: Semantics(
          label: 'Status ${tugas.judul}',
          child: Checkbox(value: tugas.selesai, onChanged: (_) => onUbah()),
        ),
      ),
    );
  }
}
