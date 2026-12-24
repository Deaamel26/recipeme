import 'package:flutter/material.dart';

class KolomInput extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final bool rahasia;
  final int baris;
  final String? Function(String?)? validator;

  const KolomInput({super.key, required this.label, this.controller,
      this.rahasia = false, this.baris = 1, this.validator});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: controller,
          obscureText: rahasia,
          maxLines: baris,
          decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
          validator: validator ??
              (v) => (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null,
        ),
      );
}
