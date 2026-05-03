# 📚 Configuración de Firebase - Heladería

1. **Vínculo**: Ejecutar `flutterfire configure`.
2. **Colecciones**: Crear la colección `helados` con los documentos de productos.
3. **Seguridad**: Regla para proteger el inventario:
   ```javascript
   allow read, write: if request.auth != null;