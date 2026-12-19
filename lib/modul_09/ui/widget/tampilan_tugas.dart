import 'package:flutter/material.dart';

import '../../../modul_08/model/tugas.dart';
import '../../data/simulasi_tugas.dart';
import '../../data/sinkron_simulasi.dart';
import 'isi_daftar_tugas.dart';
import 'progres_sinkron.dart';

/// Kerangka layar daftar stateless: dipakai ulang oleh Modul 09, 10, dan 11.
class TampilanTugas extends StatelessWidget {
  final String judulAppBar;
  final bool memuat;
  final bool gagal;
  final List<Tugas> daftar;
  final ValueChanged<Skenario> muat;
  final VoidCallback tambah;
  final ValueChanged<int> ubah;
  final ValueChanged<int> buka;

  const TampilanTugas({
    super.key,
    this.judulAppBar = 'Tugas Kuliah (Modul 09 · Async)',
    required this.memuat,
    required this.gagal,
    required this.daftar,
    required this.muat,
    required this.tambah,
    required this.ubah,
    required this.buka,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judulAppBar)),
      floatingActionButton: FloatingActionButton(
        onPressed: memuat || gagal ? null : tambah,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final skenario in Skenario.values)
                  OutlinedButton(
                    onPressed: memuat ? null : () => muat(skenario),
                    child: Text(skenario.name),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            const Align(
              alignment: Alignment.centerLeft,
              child: ProgresSinkron(mulai: sinkronSimulasi),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: IsiDaftarTugas(
                memuat: memuat,
                gagal: gagal,
                daftar: daftar,
                muat: muat,
                ubah: ubah,
                buka: buka,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
