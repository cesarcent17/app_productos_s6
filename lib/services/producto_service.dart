import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';

class ProductoService {
  final String baseUrl = "http://10.0.2.2:3000/productos";

  Future<List<Producto>> getAll() async {
    final response = await http.get(Uri.parse(baseUrl));
    final List list = jsonDecode(response.body);
    return list.map((e) => Producto.fromJson(e)).toList();
  }

  Future<List<Producto>> getByCategoria(int categoriaId) async {
    final response =
        await http.get(Uri.parse("$baseUrl/categoria/$categoriaId"));
    final List list = jsonDecode(response.body);
    return list.map((e) => Producto.fromJson(e)).toList();
  }

  Future<void> create(Producto p) async {
    await http.post(Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(p.toJson()));
  }

  Future<void> update(Producto p) async {
    await http.put(Uri.parse("$baseUrl/${p.id}"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(p.toJson()));
  }

  Future<void> delete(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
