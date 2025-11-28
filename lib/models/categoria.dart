class Categoria {
  final int id;
  final String nombre;

  Categoria({required this.id, required this.nombre});

  factory Categoria.fromJson(Map<String, dynamic> map) {
    return Categoria(id: map["id"], nombre: map["nombre"]);
  }
}
