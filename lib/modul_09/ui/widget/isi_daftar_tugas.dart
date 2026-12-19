import 'package:flutter/material.dart';

import '../../../modul_08/model/tugas.dart';
import '../../../modul_08/ui/widget/kartu_tugas.dart';
import '../../../modul_08/ui/widget/kisi_kartu.dart';
import '../../data/simulasi_tugas.dart';

/// Memilih satu dari empat keadaan: memuat -> gagal -> kosong -> berisi.
class IsiDaftarTugas extends StatelessWidget {
  final bool memuat;
  final bool gagal;
  final List<Tugas> daftar;
  final ValueChanged<Skenario> muat;
  final ValueChanged<int> ubah;
  final ValueChanged<int> buka;

  const IsiDaftarTugas({
    super.key,
    required this.memuat,
    required this.gagal,
    required this.daftar,
    required this.muat,
    required this.ubah,
    required this.buka,
  });

  @override
  Widget build(BuildContext context) {
    if (memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    if (gagal) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Data tidak dapat dimuat.'),
            TextButton(
              onPressed: () => muat(Skenario.berhasil),
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
    }
    if (daftar.isEmpty) {
      return const Center(child: Text('Belum ada tugas.'));
    }
    return KisiKartu(
      children: [
        for (final (index, tugas) in daftar.indexed)
          KartuTugas(
            tugas: tugas,
            onUbah: () => ubah(index),
            onBuka: () => buka(index),
          ),
      ],
    );
  }
}
