import 'package:api/models/producto.dart';
import 'package:api/service/api_service.dart';
import 'package:flutter/material.dart';
import 'product_form_screen.dart';
import '../categoria.dart';
import '../theme.dart';

class ProductsListScreen extends StatefulWidget {
  const ProductsListScreen({super.key});

  @override
  State<ProductsListScreen> createState() => _ProductsListScreenState();
}

class _ProductsListScreenState extends State<ProductsListScreen> {
  late Future<List<Producto>> _futureProductos;
  final ApiService apiService = ApiService();
  String _searchQuery = '';
  Categoria? _selectedCategoryFilter;
  List<Categoria> _availableCategories = [];

  @override
  void initState() {
    super.initState();
    // Llama al método para cargar las categorías y los productos
    _fetchCategoriesAndProducts();
  }

  // Método para cargar categorías y productos
  void _fetchCategoriesAndProducts() async {
    // Carga las categorías desde la API
    final fetchedCategories = await apiService.getCategorias();
    if (!fetchedCategories.any((cat) => cat.nombre == 'Ventas')) {
      fetchedCategories.add(Categoria(id: -1, nombre: 'Ventas'));
    }
    if (!fetchedCategories.any((cat) => cat.nombre == 'Test')) {
      fetchedCategories.add(Categoria(id: -2, nombre: 'Test'));
    }
    setState(() {
      _availableCategories = fetchedCategories;
      _futureProductos = apiService.getProductos();
    });
  }

  void _refreshProductsList() {
    setState(() {
      _futureProductos = apiService.getProductos();
    });
  }

  // Método para filtrar productos según la búsqueda
  Future<List<Producto>> _getFilteredProducts() async {
    List<Producto> allProducts = await _futureProductos;
    List<Producto> filteredProducts = allProducts.where((producto) {
      final matchesSearch = _searchQuery.isEmpty ||
          producto.nombre.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          producto.descripcion.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesCategory = _selectedCategoryFilter == null ||
          producto.idCategoria == _selectedCategoryFilter!.id;
      if (_selectedCategoryFilter?.nombre == 'Ventas') {
        return producto.idCategoria == -1;
      }
      if (_selectedCategoryFilter?.nombre == 'Test') {
        return producto.idCategoria == -2;
      }

      return matchesSearch && matchesCategory;
    }).toList();
    return filteredProducts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Productos',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshProductsList,
            color: AppColors.iconColor,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar productos...',
                prefixIcon: const Icon(Icons.search, color: AppColors.iconColor),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: AppColors.iconColor),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: AppColors.surface,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'Categorías',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              children: [
                ChoiceChip(
                  label: const Text('Ventas'),
                  selected: _selectedCategoryFilter?.nombre == 'Ventas',
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: _selectedCategoryFilter?.nombre == 'Ventas'
                        ? Colors.white
                        : AppColors.text,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: AppColors.coffeeLight,
                  side: BorderSide(
                    color: _selectedCategoryFilter?.nombre == 'Ventas'
                        ? AppColors.primary
                        : Colors.grey.shade300,
                    width: 1,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategoryFilter = selected
                          ? Categoria(id: -1, nombre: 'Ventas')
                          : null;
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Test'),
                  selected: _selectedCategoryFilter?.nombre == 'Test',
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: _selectedCategoryFilter?.nombre == 'Test'
                        ? Colors.white
                        : AppColors.text,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: AppColors.coffeeLight,
                  side: BorderSide(
                    color: _selectedCategoryFilter?.nombre == 'Test'
                        ? AppColors.primary
                        : Colors.grey.shade300,
                    width: 1,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategoryFilter = selected
                          ? Categoria(id: -2, nombre: 'Test')
                          : null;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: FutureBuilder<List<Producto>>(
              future: _getFilteredProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final producto = snapshot.data![index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductFormScreen(producto: producto),
                            ),
                          ).then((value) => _refreshProductsList());
                        },
                        child: Card(
                          elevation: 4,
                          color: const Color(0xFF8B4513),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Icon(Icons.shopping_bag, size: 60, color: Colors.white.withOpacity(0.8)),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  producto.nombre,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                // Sección de las estrellas eliminada
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Text(
                                    '\$${producto.precio.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return const Center(child: Text('No hay productos.'));
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductFormScreen()),
          ).then((value) => _refreshProductsList());
        },
        label: const Text('Agregar Producto'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.iconColor,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}