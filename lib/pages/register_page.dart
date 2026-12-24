import 'package:flutter/material.dart';
import '../widgets/form_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Daftar')),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(24), children: [
            const KolomInput(label: 'Nama'),
            const KolomInput(label: 'Email'),
            const KolomInput(label: 'Password', rahasia: true),
            FilledButton(
              onPressed: () {
                if (_form.currentState!.validate()) Navigator.pop(context);
              },
              child: const Text('Daftar'),
            ),
          ]),
        ),
      );
}
