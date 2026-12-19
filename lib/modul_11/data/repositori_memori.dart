import '../../modul_08/model/tugas.dart';
import '../../modul_09/data/simulasi_tugas.dart';
import 'repositori_tugas.dart';
import 'service_tugas.dart';

/// Repository yang menerima [ServiceTugas] dari luar dan memetakan [BarisMentah]
/// ke domain model [Tugas].
class RepositoriMemori implements RepositoriTugas {
  final ServiceTugas _service;

  const RepositoriMemori(this._service);

  @override
  Future<List<Tugas>> ambil(Skenario skenario) async {
    final baris = await _service.ambilMentah(skenario);
    return [
      for (final item in baris)
        Tugas(
          item['judul'] as String,
          selesai: item['selesai'] as bool,
          lampiran: item['lampiran'] as String?,
        ),
    ];
  }
}
