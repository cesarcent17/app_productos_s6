import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/producto_service.dart';
import '../services/categoria_service.dart';
import '../models/categoria.dart';

class ProductoFormPage extends StatefulWidget {
  final Producto? producto;

  ProductoFormPage({this.producto});

  @override
  _ProductoFormPageState createState() => _ProductoFormPageState();
}

class _ProductoFormPageState extends State<ProductoFormPage> {
  final formKey = GlobalKey<FormState>();
  final productoService = ProductoService();
  final categoriaService = CategoriaService();

  List<Categoria> categorias = [];
  int? categoriaSeleccionada;

  late TextEditingController nombre;
  late TextEditingController marca;
  late TextEditingController modelo;
  late TextEditingController estado;
  late TextEditingController serie;

  @override
  void initState() {
    super.initState();
    nombre = TextEditingController(text: widget.producto?.nombre ?? "");
    marca = TextEditingController(text: widget.producto?.marca ?? "");
    modelo = TextEditingController(text: widget.producto?.modelo ?? "");
    estado = TextEditingController(text: widget.producto?.estado ?? "");
    serie = TextEditingController(text: widget.producto?.serie ?? "");
    categoriaSeleccionada = widget.producto?.categoriaId;
    cargarCategorias();
  }

  Future<void> cargarCategorias() async {
    categorias = await categoriaService.getAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEAF2FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF0056A0),
        title: Text(widget.producto == null
            ? "Nuevo Producto"
            : "Editar Producto"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              campo(nombre, "Nombre"),
              campo(marca, "Marca"),
              campo(modelo, "Modelo"),
              campo(estado, "Estado"),
              campo(serie, "Serie"),

              // CATEGORÍA
              DropdownButtonFormField<int>(
                decoration: InputDecoration(
                    labelText: "Categoría",
                    filled: true,
                    fillColor: Colors.white),
                value: categoriaSeleccionada,
                items: categorias
                    .map((c) => DropdownMenuItem(
                        value: c.id, child: Text(c.nombre)))
                    .toList(),
                onChanged: (value) => setState(() {
                  categoriaSeleccionada = value;
                }),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0056A0),
                ),
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final p = Producto(
                      id: widget.producto?.id,
                      nombre: nombre.text,
                      marca: marca.text,
                      modelo: modelo.text,
                      estado: estado.text,
                      serie: serie.text,
                      categoria: "",
                      categoriaId: categoriaSeleccionada!,
                    );

                    widget.producto == null
                        ? await productoService.create(p)
                        : await productoService.update(p);

                    Navigator.pop(context);
                  }
                },
                child: Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget campo(TextEditingController c, String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: t,
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
