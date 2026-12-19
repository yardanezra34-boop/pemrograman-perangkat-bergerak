import '../../modul_09/data/simulasi_tugas.dart';

/// Bentuk data mentah yang dikembalikan Service (sebelum dipetakan ke [Tugas]).
typedef BarisMentah = Map<String, Object?>;

/// Kontrak sumber data mentah (stateless).
abstract interface class ServiceTugas {
  Future<List<BarisMentah>> ambilMentah(Skenario skenario);
}

/// Service simulasi: jeda 600 ms (atau 3 detik untuk [Skenario.lambat]), 2 tugas.
class ServiceSimulasi implements ServiceTugas {
  const ServiceSimulasi();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    final jeda = skenario == Skenario.lambat
        ? const Duration(seconds: 3)
        : const Duration(milliseconds: 600);
    await Future<void>.delayed(jeda);
    return switch (skenario) {
      Skenario.berhasil || Skenario.lambat => [
        {'judul': 'Baca materi Dart', 'selesai': false},
        {'judul': 'Rancang layar daftar', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('Sumber data gagal'),
    };
  }
}

/// Service fixture: langsung selesai (0 ms), 1 tugas untuk demo/uji cepat.
class ServiceFixture implements ServiceTugas {
  const ServiceFixture();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    return switch (skenario) {
      Skenario.berhasil || Skenario.lambat => [
        {'judul': 'Tugas dari fixture', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('Fixture disetel gagal'),
    };
  }
}

/// ServiceTiga (Tugas Mandiri Tingkat 1 Modul 11): mengembalikan 3 judul tugas.
class ServiceTiga implements ServiceTugas {
  const ServiceTiga();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    return switch (skenario) {
      Skenario.berhasil || Skenario.lambat => [
        {'judul': 'Susun diagram MVVM', 'selesai': false},
        {'judul': 'Tulis kontrak repository', 'selesai': true},
        {'judul': 'Uji dengan fake service', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('ServiceTiga disetel gagal'),
    };
  }
}
