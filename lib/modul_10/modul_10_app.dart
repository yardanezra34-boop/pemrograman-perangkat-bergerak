import 'package:flutter/material.dart';

import '../modul_08/data/perangkat_nyata.dart';
import '../modul_09/data/simulasi_tugas.dart';
import 'ui/daftar_tugas_layar.dart';

class Modul10App extends StatelessWidget {
  const Modul10App({super.key});

  @override
  Widget build(BuildContext context) {
    return const DaftarTugasLayar(
      ambil: muatSimulasi,
      perangkat: PerangkatNyata(),
    );
  }
}
