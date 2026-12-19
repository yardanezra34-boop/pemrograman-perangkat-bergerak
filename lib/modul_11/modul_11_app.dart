import 'package:flutter/material.dart';

import '../modul_08/data/perangkat_nyata.dart';
import '../modul_10/ui/daftar_tugas_layar.dart';
import 'data/repositori_memori.dart';
import 'data/service_tugas.dart';

/// Komposisi dependensi MVVM Modul 11.
/// Mendukung `--dart-define=FIXTURE=true` dan `--dart-define=SUMBER=tiga|fixture`.
class Modul11App extends StatelessWidget {
  const Modul11App({super.key});

  ServiceTugas _pilihService() {
    const sumber = String.fromEnvironment('SUMBER');
    const pakaiFixture = bool.fromEnvironment('FIXTURE');
    if (pakaiFixture) return const ServiceFixture();
    return switch (sumber) {
      'tiga' => const ServiceTiga(),
      'fixture' => const ServiceFixture(),
      _ => const ServiceSimulasi(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final repositori = RepositoriMemori(_pilihService());
    return DaftarTugasLayar(
      judulAppBar: 'Tugas Kuliah (Modul 11 · MVVM)',
      ambil: repositori.ambil,
      perangkat: const PerangkatNyata(),
    );
  }
}
