import '../modul_08/data/tugas_contoh.dart';
import '../modul_08/model/tugas.dart';

/// Skenario simulasi sumber data. Dipilih lewat tombol di layar agar empat
/// keadaan (berhasil, kosong, gagal, lambat) dapat dicoba tanpa server.
enum Skenario { berhasil, kosong, gagal, lambat }

/// Meniru pembacaan data yang butuh waktu 600 ms (atau 3 detik untuk [Skenario.lambat]).
Future<List<Tugas>> muatSimulasi(Skenario skenario) async {
  final jeda = skenario == Skenario.lambat
      ? const Duration(seconds: 3)
      : const Duration(milliseconds: 600);
  await Future<void>.delayed(jeda);
  return switch (skenario) {
    Skenario.berhasil || Skenario.lambat => tugasContoh,
    Skenario.kosong => const <Tugas>[],
    Skenario.gagal => throw StateError('Sumber data gagal'),
  };
}
