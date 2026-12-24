import 'package:flutter/material.dart';
import '../services/resep_service.dart';
import '../widgets/kartu_resep.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ResepService().semua();
    return Column(children: [
      const Padding(
        padding: EdgeInsets.all(12),
        child: SearchBar(hintText: 'Cari resep...', leading: Icon(Icons.search)),
      ),
      Expanded(
        // responsif: jumlah kolom mengikuti lebar layar
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 260, childAspectRatio: 0.85),
          itemCount: data.length,
          itemBuilder: (_, i) => KartuResep(resep: data[i]),
        ),
      ),
    ]);
  }
}
