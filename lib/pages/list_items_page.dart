import 'package:flutter/material.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../services/database_service.dart';
import '../models/item.dart';

class ListarItensPage extends StatefulWidget {
  const ListarItensPage({super.key});

  @override
  State<ListarItensPage> createState() => _ListarItensPageState();
}

class _ListarItensPageState extends State<ListarItensPage> {
  final DatabaseService _db = DatabaseService();
  late Query _ref;
  String? uid;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    uid = user?.uid;
    if (uid != null) {
      _ref = _db.itemsQuery(uid!);
    }
  }

  String _format(dynamic ts) {
    int millis;
    if (ts is int) {
      millis = ts;
    } else if (ts is double) {
      millis = ts.toInt();
    } else {
      millis = int.tryParse(ts?.toString() ?? '') ?? 0;
    }
    final dt = DateTime.fromMillisecondsSinceEpoch(millis);
    return DateFormat('dd/MM/yyyy HH:mm').format(dt);
  }

  void _showDetails(DataSnapshot snap) {
    final value = snap.value;
    if (value == null) return;
    final map = Map<String, dynamic>.from(value as Map<dynamic, dynamic>);
    showDialog(context: context, builder: (_) {
      return AlertDialog(
        title: Text(map['nome'] ?? ''),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Descrição: ${map['descricao'] ?? ''}'),
            const SizedBox(height:8),
            Text('Data: ${_format(map['data'] ?? 0)}'),
          ],
        ),
        actions: [
          TextButton(onPressed: ()=> Navigator.pop(context), child: const Text('Fechar')),
          TextButton(onPressed: () async {
            final confirm = await showDialog(context: context, builder: (_) {
              return AlertDialog(
                title: const Text('Confirmar remoção'),
                content: const Text('Deseja remover este item?'),
                actions: [
                  TextButton(onPressed: ()=> Navigator.pop(context,false), child: const Text('Não')),
                  TextButton(onPressed: ()=> Navigator.pop(context,true), child: const Text('Sim')),
                ],
              );
            });
            if (confirm == true) {
              if (uid != null && snap.key != null) {
                await _db.removeItem(uid!, snap.key!);
              }
              if (!mounted) return;
              Navigator.pop(context);
            }
          }, child: const Text('Remover', style: TextStyle(color: Colors.red))),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (uid == null) {
      return const Scaffold(body: Center(child: Text('Usuário não autenticado')));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Seus Itens')),
      body: FirebaseAnimatedList(
        query: _ref,
        itemBuilder: (context, snapshot, animation, index) {
          if (snapshot.value == null) return const SizedBox.shrink();
          final map = Map<String, dynamic>.from(snapshot.value as Map<dynamic, dynamic>);
          final item = Item.fromMap(map, snapshot.key!);
          return Card(
            child: ListTile(
              title: Text(item.nome),
              subtitle: Text('${item.descricao}\n${_format(item.data)}'),
              isThreeLine: true,
              onTap: () => _showDetails(snapshot),
            ),
          );
        },
        defaultChild: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
