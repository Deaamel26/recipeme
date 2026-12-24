import 'package:flutter/material.dart';
import 'home_page.dart';
import 'favorit_page.dart';
import 'profil_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _i = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(['RecipeMe', 'Favorit', 'Profil'][_i])),
        body: const [HomePage(), FavoritPage(), ProfilPage()][_i],
        floatingActionButton: _i == 0
            ? FloatingActionButton(
                onPressed: () => Navigator.pushNamed(context, '/tambah'),
                child: const Icon(Icons.add))
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _i,
          onDestinationSelected: (i) => setState(() => _i = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
            NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorit'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      );
}
