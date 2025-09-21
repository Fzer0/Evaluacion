import 'package:api/categoria.dart';
import 'package:api/models/producto.dart';
import 'package:api/service/api_service.dart';
import 'package:flutter/material.dart';
import '../theme.dart'; 

class ProductFormScreen extends StatefulWidget {
  final Producto? producto;
  const ProductFormScreen({super.key, this.producto});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  final ApiService apiService = ApiService();

  Future<List<Categoria>>? _futureCategorias;
  Categoria? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _futureCategorias = apiService.getCategorias();

    if (widget.producto != null) {
      _nombreController.text = widget.producto!.nombre;
      _descripcionController.text = widget.producto!.descripcion;
      _precioController.text = widget.producto!.precio.toString();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final newProduct = Producto(
        id: widget.producto?.id ?? 0,
        nombre: _nombreController.text,
        descripcion: _descripcionController.text,
        precio: double.parse(_precioController.text),
        idCategoria: _selectedCategory!.id,
      );

      try {
        if (widget.producto == null) {
          await apiService.addProducto(newProduct);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Producto agregado con éxito')));
            Navigator.pop(context);
          }
        } else {
          await apiService.updateProducto(newProduct);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Producto actualizado con éxito')));
            Navigator.pop(context);
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error al guardar: $e')));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background, // Color de fondo del App Bar
        title: Text(
          widget.producto == null ? 'Registrar Producto' : 'Editar Producto',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.text), // Color de texto
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.iconColor), // Color de los iconos
        actions: widget.producto != null
            ? [
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    try {
                      await apiService.deleteProducto(widget.producto!.id);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Producto eliminado')));
                        Navigator.pop(context);
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Error al eliminar: $e')));
                      }
                    }
                  },
                ),
              ]
            : null,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                style: const TextStyle(color: AppColors.text), // Color del texto
                decoration: InputDecoration(
                  labelText: 'Nombre del Producto',
                  labelStyle: const TextStyle(color: AppColors.textLight),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, ingrese un nombre' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descripcionController,
                style: const TextStyle(color: AppColors.text),
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  labelStyle: const TextStyle(color: AppColors.textLight),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) => value!.isEmpty
                    ? 'Por favor, ingrese una descripción'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _precioController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: AppColors.text),
                decoration: InputDecoration(
                  labelText: 'Precio',
                  labelStyle: const TextStyle(color: AppColors.textLight),
                  prefixText: '\$ ',
                  prefixStyle: const TextStyle(color: AppColors.text),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Por favor, ingrese un precio' : null,
              ),
              const SizedBox(height: 16),
              FutureBuilder<List<Categoria>>(
                future: _futureCategorias,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return const Text('Error al cargar categorías');
                  } else if (snapshot.hasData) {
                    if (widget.producto != null && _selectedCategory == null) {
                      try {
                        _selectedCategory = snapshot.data!.firstWhere(
                          (cat) => cat.id == widget.producto!.idCategoria,
                        );
                      } catch (e) {
                        _selectedCategory = null;
                      }
                    }

                    return DropdownButtonFormField<Categoria>(
                      value: _selectedCategory,
                      dropdownColor: Colors.white, // Fondo del menú desplegable
                      style: const TextStyle(color: AppColors.text), // Color del texto
                      decoration: InputDecoration(
                        labelText: 'Categoría',
                        labelStyle: const TextStyle(color: AppColors.textLight),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: snapshot.data!.map((Categoria cat) {
                        return DropdownMenuItem<Categoria>(
                          value: cat,
                          child: Text(cat.nombre),
                        );
                      }).toList(),
                      onChanged: (Categoria? newValue) {
                        setState(() {
                          _selectedCategory = newValue;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Seleccione una categoría' : null,
                    );
                  } else {
                    return const Text('No hay categorías disponibles');
                  }
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary, // Color de fondo del botón
                  foregroundColor: Colors.white, // Color del texto
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  widget.producto == null ? 'Guardar Producto' : 'Actualizar',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}