import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/helado_model.dart';
import '../services/firestore_service.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/action_buttons.dart';

class HeladoFormScreen extends StatefulWidget {
  final HeladoModel? helado;

  const HeladoFormScreen({super.key, this.helado});

  @override
  State<HeladoFormScreen> createState() => _HeladoFormScreenState();
}

class _HeladoFormScreenState extends State<HeladoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreController;
  late TextEditingController _precioController;
  late TextEditingController _stockController;
  
  String _selectedCategoria = 'Conos';
  final List<String> _categorias = ['Conos', 'Shakes', 'Blizzards', 'Sundae'];

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.helado?.nombre ?? '');
    _precioController = TextEditingController(text: widget.helado?.precio.toString() ?? '');
    _stockController = TextEditingController(text: widget.helado?.stock.toString() ?? '');
    
    if (widget.helado != null && _categorias.contains(widget.helado!.categoria)) {
      _selectedCategoria = widget.helado!.categoria;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.helado != null;
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: CustomAppBar(
        title: isEditing ? 'Editar Helado' : 'Nuevo Helado',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Producto',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategoria,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  border: OutlineInputBorder(),
                ),
                items: _categorias.map((categoria) {
                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategoria = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _precioController,
                decoration: const InputDecoration(
                  labelText: 'Precio (\$)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo requerido';
                  if (double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Debe ser un número mayor a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stockController,
                decoration: const InputDecoration(
                  labelText: 'Stock Inicial',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo requerido';
                  if (int.tryParse(value) == null || int.parse(value) < 0) {
                    return 'Debe ser un entero mayor o igual a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              PrimaryActionButton(
                text: 'Guardar',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final heladoData = HeladoModel(
                      id: widget.helado?.id ?? '',
                      nombre: _nombreController.text.trim(),
                      categoria: _selectedCategoria,
                      precio: double.parse(_precioController.text.trim()),
                      stock: int.parse(_stockController.text.trim()),
                    );

                    if (isEditing) {
                      await firestoreService.updateHelado(heladoData);
                    } else {
                      await firestoreService.addHelado(heladoData);
                    }
                    if (mounted) Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    super.dispose();
  }
}
