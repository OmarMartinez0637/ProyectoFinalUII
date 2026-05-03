class HeladoModel {
  String id;
  String nombre;
  String categoria;
  double precio;
  int stock;

  HeladoModel({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.stock,
  });

  factory HeladoModel.fromMap(Map<String, dynamic> data, String documentId) {
    return HeladoModel(
      id: documentId,
      nombre: data['nombre'] ?? '',
      categoria: data['categoria'] ?? '',
      precio: (data['precio'] ?? 0).toDouble(),
      stock: data['stock'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'categoria': categoria,
      'precio': precio,
      'stock': stock,
    };
  }
}
