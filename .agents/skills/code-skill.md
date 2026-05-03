# 💻 Skill de Código - Heladería

Estándares técnicos para la gestión de la heladería.

## Arquitectura
- **Models**: `HeladoModel` (nombre, categoria, precio, stock).
- **Services**: `FirestoreService` para persistencia en la colección `helados`.
- **Utils**: `Helpers` para formateo de moneda y validación de inventario.

## Operaciones CRUD
- ✅ **CREATE**: Alta de nuevos helados o sabores.
- ✅ **READ**: Listado dinámico por categoría (Conos, Shakes, Blizzards).
- ✅ **UPDATE**: Actualización de precios y nivel de stock.
- ✅ **DELETE**: Eliminación de productos fuera de temporada.

## Reglas de Implementación
- El campo `precio` debe ser numérico y mayor a cero.
- El `stock` debe actualizarse automáticamente tras cada registro de venta.