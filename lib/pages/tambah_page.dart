import 'package:flutter/material.dart';
import '../widgets/form_auth.dart';

class TambahPage extends StatefulWidget {
  const TambahPage({super.key});
  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tambah Resep')),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            const KolomInput(label: 'Judul'),
            const KolomInput(label: 'Kategori'),
            const KolomInput(label: 'Bahan', baris: 4),
            const KolomInput(label: 'Langkah', baris: 4),
            FilledButton(
              onPressed: () {
                if (_form.currentState!.validate()) Navigator.pop(context);
              },
              child: const Text('Simpan'),
            ),
          ]),
        ),
      );
}
