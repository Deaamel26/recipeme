import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/form_auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (!_form.currentState!.validate()) return;
    final ok = await AuthService().login(_email.text, _pass.text);
    if (ok && mounted) Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _form,
                child: Column(children: [
                  const Icon(Icons.restaurant_menu, size: 72),
                  Text('RecipeMe', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 24),
                  KolomInput(label: 'Email', controller: _email,
                      validator: (v) => (v ?? '').contains('@') ? null : 'Email tidak valid'),
                  KolomInput(label: 'Password', controller: _pass, rahasia: true,
                      validator: (v) => (v ?? '').length >= 6 ? null : 'Minimal 6 karakter'),
                  FilledButton(onPressed: _masuk, child: const Text('Masuk')),
                  TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Text('Belum punya akun? Daftar')),
                ]),
              ),
            ),
          ),
        ),
      );
}
