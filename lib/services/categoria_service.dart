import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/categoria.dart';

class CategoriaService {
  final String baseUrl = "http://10.0.2.2:3000/categorias";

  Future<List<Categoria>> getAll() async {
    final response = await http.get(Uri.parse(baseUrl));
    final List list = jsonDecode(response.body);
    return list.map((e) => Categoria.fromJson(e)).toList();
  }
}
