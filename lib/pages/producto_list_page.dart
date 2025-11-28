import 'package:flutter/material.dart';
import '../services/producto_service.dart';
import '../services/categoria_service.dart';
import '../models/producto.dart';
import '../models/categoria.dart';
import 'producto_form_page.dart';

class ProductoListPage extends StatefulWidget {
  @override
  _ProductoListPageState createState() => _ProductoListPageState();
}

class _ProductoListPageState extends State<ProductoListPage> {
  final productoService = ProductoService();
  final categoriaService = CategoriaService();

  List<Producto> productos = [];
  List<Categoria> categorias = [];
  int? filtroCategoria;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    categorias = await categoriaService.getAll();
    productos = await productoService.getAll();
    setState(() {});
  }

  Future<void> filtrar(int categoriaId) async {
    productos = await productoService.getByCategoria(categoriaId);
    setState(() {
      filtroCategoria = categoriaId;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEAF2FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF0056A0),
        title: Text("Inventario UISRAEL — César Centurión 7A",
            style: TextStyle(color: Colors.white)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF0056A0),
        child: Icon(Icons.add),
        onPressed: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProductoFormPage()))
                .then((_) => cargarDatos()),
      ),
      body: Column(
        children: [
          // FILTRO
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButtonFormField<int>(
              decoration: InputDecoration(
                  labelText: "Filtrar por categoría",
                  border: OutlineInputBorder(),
                  fillColor: Colors.white,
                  filled: true),
              value: filtroCategoria,
              items: categorias
                  .map((c) => DropdownMenuItem(
                      value: c.id, child: Text(c.nombre)))
                  .toList(),
              onChanged: (value) {
                if (value != null) filtrar(value);
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, i) {
                final p = productos[i];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text("${p.nombre} (${p.marca})"),
                    subtitle: Text("Categoría: ${p.categoria}"),
                    trailing: Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductoFormPage(producto: p),
                      ),
                    ).then((_) => cargarDatos()),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
