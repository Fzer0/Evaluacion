import 'dart:convert';
import 'package:api/categoria.dart';
import 'package:api/models/producto.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://192.168.100.3:8012/APIAPPJAPON';

  // Obtiene todos los productos de la API
  Future<List<Producto>> getProductos() async {
    final response = await http.get(Uri.parse('$baseUrl/productos.php'));
    if (response.statusCode == 200) {
      Iterable jsonList = json.decode(response.body);
      return jsonList.map((item) => Producto.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar productos');
    }
  }

  // Agrega un nuevo producto a la API
  Future<void> addProducto(Producto producto) async {
    final response = await http.post(
      Uri.parse('$baseUrl/productos.php'),
      body: {
        'nombre': producto.nombre,
        'descripcion': producto.descripcion,
        'precio': producto.precio.toString(),
        'idCategoria': producto.idCategoria.toString(),
      },
    );
    if (response.statusCode != 201) {
      throw Exception('Error al agregar producto');
    }
  }

  // Actualiza un producto existente en la API
  Future<void> updateProducto(Producto producto) async {
    final response = await http.post(
      Uri.parse('$baseUrl/productos.php'),
      body: {
        'idProductos': producto.id.toString(),
        'nombre': producto.nombre,
        'descripcion': producto.descripcion,
        'precio': producto.precio.toString(),
        'idCategoria': producto.idCategoria.toString(),
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Error al actualizar producto');
    }
  }

  // Elimina un producto de la API
  Future<void> deleteProducto(int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/productos.php'),
      body: {'idProductos': id.toString()},
    );
    if (response.statusCode != 200) {
      throw Exception('Error al eliminar producto');
    }
  }

  // Obtiene todas las categorías de la API
  Future<List<Categoria>> getCategorias() async {
    final response = await http.get(Uri.parse('$baseUrl/categorias.php'));
    if (response.statusCode == 200) {
      Iterable jsonList = json.decode(response.body);
      return jsonList.map((item) => Categoria.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar categorías');
    }
  }
}
