class Item {
  String? key;
  final String nome;
  final String descricao;
  final int data;

  Item({this.key, required this.nome, required this.descricao, required this.data});

  Map<String, dynamic> toMap() => {
    'nome': nome,
    'descricao': descricao,
    'data': data,
  };

  factory Item.fromMap(Map<dynamic, dynamic> map, String key) {
    return Item(
      key: key,
      nome: map['nome'] ?? '',
      descricao: map['descricao'] ?? '',
      data: map['data'] ?? 0,
    );
  }
}
