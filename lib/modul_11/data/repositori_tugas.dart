import '../../modul_08/model/tugas.dart';
import '../../modul_09/data/simulasi_tugas.dart';

/// Kontrak repository pada arsitektur MVVM Modul 11.
abstract interface class RepositoriTugas {
  Future<List<Tugas>> ambil(Skenario skenario);
}
