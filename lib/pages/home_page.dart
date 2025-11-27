import 'package:flutter/material.dart';
import '../auth/auth_service.dart';
import 'add_item_page.dart';
import 'list_items_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Página Principal')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text('Logado como: ${user?.email ?? '---'}'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddItemPage())),
            child: const Text('Adicionar Item'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListarItensPage())),
            child: const Text('Listar Itens'),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () async {
              final navigator = Navigator.of(context);
              await _auth.signOut();
              if (!mounted) return;
              navigator.pushReplacementNamed('/login');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout'),
          )
        ],),
      ),
    );
  }
}
