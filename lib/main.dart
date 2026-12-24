import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/main_page.dart';
import 'pages/tambah_page.dart';

void main() => runApp(const ResepApp());

class ResepApp extends StatelessWidget {
  const ResepApp({super.key});

  ThemeData _tema(Brightness b) => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange, brightness: b),
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecipeMe',
      debugShowCheckedModeBanner: false,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/home': (_) => const MainPage(),
        '/tambah': (_) => const TambahPage(),
      },
    );
  }
}
