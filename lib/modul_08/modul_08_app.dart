import 'package:flutter/material.dart';

import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

class Modul08App extends StatelessWidget {
  const Modul08App({super.key});

  @override
  Widget build(BuildContext context) {
    return const DaftarTugasLayar(perangkat: PerangkatNyata());
  }
}
