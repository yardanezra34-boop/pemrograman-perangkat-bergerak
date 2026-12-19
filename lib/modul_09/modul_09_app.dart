import 'package:flutter/material.dart';

import '../modul_08/data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

class Modul09App extends StatelessWidget {
  const Modul09App({super.key});

  @override
  Widget build(BuildContext context) {
    return const DaftarTugasLayar(perangkat: PerangkatNyata());
  }
}
