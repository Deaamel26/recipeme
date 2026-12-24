import 'package:flutter/material.dart';
import '../models/resep.dart';
import '../pages/detail_page.dart';

class KartuResep extends StatelessWidget {
  final Resep resep;
  const KartuResep({super.key, required this.resep});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => DetailPage(resep: resep))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ColoredBox(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: const Icon(Icons.restaurant, size: 48),
              ),
            ),
            ListTile(
              title: Text(resep.judul, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text('${resep.kategori} • ${resep.menit} menit',
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      ),
    );
  }
}
