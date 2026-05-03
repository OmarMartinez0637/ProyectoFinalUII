import 'package:flutter/material.dart';
import '../models/helado_model.dart';

class IceCreamCard extends StatelessWidget {
  final HeladoModel helado;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const IceCreamCard({
    super.key,
    required this.helado,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isLowStock = helado.stock < 10;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFED1C24), width: 1), // Red border
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          helado.nombre,
          style: const TextStyle(
            color: Color(0xFFED1C24),
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Categoría: ${helado.categoria}'),
            Text('Precio: \$${helado.precio.toStringAsFixed(2)}'),
            Row(
              children: [
                Text('Stock: ${helado.stock}'),
                if (isLowStock) ...[
                  const SizedBox(width: 8),
                  const Icon(Icons.warning, color: Color(0xFFFFD100), size: 16),
                  const Text(
                    ' Bajo stock',
                    style: TextStyle(color: Color(0xFFD4A000), fontSize: 12), // Darker yellow for text
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
