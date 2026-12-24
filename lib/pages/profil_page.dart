import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(children: [
        const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Pengguna Demo'),
            subtitle: Text('demo@recipeme.id')),
        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Logout'),
          onTap: () => Navigator.pushReplacementNamed(context, '/login'),
        ),
      ]);
}
