class Producto {
  final int? id;
  final String nombre;
  final String marca;
  final String modelo;
  final String estado;
  final String serie;
  final String categoria;
  final int categoriaId;

  Producto({
    this.id,
    required this.nombre,
    required this.marca,
    required this.modelo,
    required this.estado,
    required this.serie,
    required this.categoria,
    required this.categoriaId,
  });

  factory Producto.fromJson(Map<String, dynamic> map) {
    return Producto(
      id: map["id"],
      nombre: map["nombre"],
      marca: map["marca"],
      modelo: map["modelo"],
      estado: map["estado"],
      serie: map["serie"],
      categoria: map["categoria"] ?? "",
      categoriaId: map["categoria_id"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nombre": nombre,
      "marca": marca,
      "modelo": modelo,
      "estado": estado,
      "serie": serie,
      "categoria_id": categoriaId
    };
  }
}
