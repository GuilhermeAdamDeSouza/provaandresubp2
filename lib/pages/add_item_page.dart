import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/database_service.dart';
import '../models/item.dart';

class AddItemPage extends StatefulWidget {
  const AddItemPage({super.key});

  @override
  State<AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  final _formKey = GlobalKey<FormState>();
  String nome = '';
  String descricao = '';
  bool loading = false;
  final DatabaseService _db = DatabaseService();

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { loading = true; });
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('Usuário não autenticado');
      final item = Item(nome: nome, descricao: descricao, data: DateTime.now().millisecondsSinceEpoch);
      await _db.addItem(user.uid, item);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item salvo com sucesso')));
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro: $e')));
    } finally {
      if (mounted) {
        setState(() { loading = false; });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Item')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Nome'),
              onChanged: (v) => nome = v,
              validator: (v) => v != null && v.isNotEmpty ? null : 'Informe o nome',
            ),
            const SizedBox(height: 12),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Descrição'),
              onChanged: (v) => descricao = v,
              validator: (v) => v != null && v.isNotEmpty ? null : 'Informe a descrição',
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : _save,
              child: loading ? const CircularProgressIndicator() : const Text('Salvar'),
            ),
          ]),
        ),
      ),
    );
  }
}
