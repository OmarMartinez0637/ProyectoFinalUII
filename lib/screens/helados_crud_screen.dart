import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/helado_model.dart';
import '../services/firestore_service.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/ice_cream_card.dart';
import 'helado_form_screen.dart';

class HeladosCrudScreen extends StatelessWidget {
  const HeladosCrudScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: const CustomAppBar(title: 'Gestión de Helados'),
      body: StreamBuilder<List<HeladoModel>>(
        stream: firestoreService.getHelados(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar los helados'));
          }

          final helados = snapshot.data ?? [];

          if (helados.isEmpty) {
            return const Center(child: Text('No hay helados registrados.'));
          }

          return ListView.builder(
            itemCount: helados.length,
            itemBuilder: (context, index) {
              final helado = helados[index];
              return IceCreamCard(
                helado: helado,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HeladoFormScreen(helado: helado),
                    ),
                  );
                },
                onDelete: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Confirmar Eliminación'),
                      content: Text('¿Deseas eliminar el helado ${helado.nombre}?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () {
                            firestoreService.deleteHelado(helado.id);
                            Navigator.pop(ctx);
                          },
                          child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFED1C24),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const HeladoFormScreen(),
            ),
          );
        },
      ),
    );
  }
}
