class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int idCategoria;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.idCategoria,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['idProductos'] is int
          ? json['idProductos']
          : int.parse(json['idProductos']),
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      precio: json['precio'] is double
          ? json['precio']
          : double.parse(json['precio'].toString()),
      idCategoria: json['idCategoria'] is int
          ? json['idCategoria']
          : int.parse(json['idCategoria']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idProductos': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'idCategoria': idCategoria,
    };
  }
}