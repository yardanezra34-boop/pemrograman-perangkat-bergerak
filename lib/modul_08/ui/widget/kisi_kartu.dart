import 'package:flutter/material.dart';

/// Menyusun [children] dalam satu kolom (< 600 dp) atau dua kolom (>= 600 dp).
class KisiKartu extends StatelessWidget {
  final List<Widget> children;

  const KisiKartu({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, batas) {
        const jarak = 12.0;
        final jumlahKolom = batas.maxWidth >= 600 ? 2 : 1;
        final lebarKartu =
            (batas.maxWidth - jarak * (jumlahKolom - 1)) / jumlahKolom;
        return SingleChildScrollView(
          child: Wrap(
            spacing: jarak,
            runSpacing: jarak,
            children: [
              for (final kartu in children)
                SizedBox(width: lebarKartu, child: kartu),
            ],
          ),
        );
      },
    );
  }
}
