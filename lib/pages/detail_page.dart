import 'package:flutter/material.dart';
import '../models/resep.dart';

class DetailPage extends StatelessWidget {
  final Resep resep;
  const DetailPage({super.key, required this.resep});

  @override
  Widget build(BuildContext context) {
    final judul = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(title: Text(resep.judul), actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('${resep.kategori} • ${resep.menit} menit'),
        const SizedBox(height: 16),
        Text('Bahan', style: judul),
        for (final b in resep.bahan) Text('• $b'),
        const SizedBox(height: 16),
        Text('Langkah', style: judul),
        for (var i = 0; i < resep.langkah.length; i++)
          Text('${i + 1}. ${resep.langkah[i]}'),
      ]),
    );
  }
}
