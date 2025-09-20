# Mini ERP - Clientes y Facturas

Aplicación Flutter que implementa un sistema básico de gestión empresarial (ERP) para clientes y facturas, utilizando tanto API REST como GraphQL.

## Características

### Implementado
- **Modelos de datos**: Cliente y Factura
- **Servicios**: Cliente, Factura y REST
- **Controladores**: Gestión de estado con GetX
- **Pantallas**: Lista de clientes, detalles de cliente, formulario de facturas
- **Widgets**: Cards para clientes y facturas
- **Configuración**: Material Design 3, tema personalizado

### Tecnologías Utilizadas
- **Flutter**: Framework de desarrollo móvil
- **GraphQL**: Para consultas de datos
- **REST API**: Para operaciones CRUD
- **GetX**: Para gestión de estado
- **Material Design 3**: Para la interfaz de usuario

## Funcionalidades

### Gestión de Clientes
- Listado de clientes
- Detalles de cliente con información completa
- Avatar con iniciales del cliente
- Estado visual de cliente activo

### Gestión de Facturas
- Listado de facturas por cliente
- Formulario para crear/editar facturas
- Estados de facturas (pendiente/pagada)
- Información de monto y fecha

### APIs Implementadas

#### REST API
- `GET /clientes` - Obtener todos los clientes
- `POST /clientes` - Crear nuevo cliente
- `GET /clientes/:id` - Obtener cliente por ID
- `PUT /clientes/:id` - Actualizar cliente
- `DELETE /clientes/:id` - Eliminar cliente
- `POST /facturas` - Crear nueva factura
- `GET /facturas?clienteId=1` - Obtener facturas por cliente
- `GET /facturas/:id` - Obtener factura por ID
- `PUT /facturas/:id` - Actualizar factura
- `DELETE /facturas/:id` - Eliminar factura

#### GraphQL
- Consultas para obtener clientes con sus facturas
- Mutations para crear/editar entidades

## 🚀 Instalación y Configuración

### Prerrequisitos
- Flutter SDK (versión 3.7.0 o superior)
- Dart SDK
- Android Studio o VS Code con Flutter extension
- Android SDK (para desarrollo Android)

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd app_flutter_graphql-main
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Configurar Android** (si es necesario)
   - El archivo `android/local.properties` ya está configurado
   - Asegúrate de tener el Android SDK instalado en la ruta especificada

4. **Ejecutar la aplicación**
   ```bash
   # Para Android
   flutter run

   # Para iOS (solo en macOS)
   flutter run -d ios

   # Para Web
   flutter run -d chrome
   ```

### Verificación de la instalación
```bash
flutter doctor
```

Si tienes problemas con el Android SDK, el archivo `local.properties` ya está configurado con la ruta estándar.

## Estructura del Proyecto

```
lib/
├── config/
│   └── graphql_config.dart          # Configuración de GraphQL
├── controllers/
│   ├── cliente_controller.dart      # Controlador de clientes
│   └── factura_controller.dart      # Controlador de facturas
├── models/
│   ├── cliente.dart                 # Modelo de Cliente
│   └── factura.dart                 # Modelo de Factura
├── screens/
│   ├── home_screen.dart             # Pantalla principal
│   ├── cliente_detail_screen.dart   # Detalles de cliente
│   └── factura_form_screen.dart     # Formulario de facturas
├── services/
│   ├── cliente_service.dart         # Servicio GraphQL para clientes
│   ├── factura_service.dart         # Servicio GraphQL para facturas
│   └── rest_service.dart            # Servicio REST para operaciones CRUD
├── widgets/
│   ├── cliente_card.dart            # Widget para mostrar cliente
│   └── factura_card.dart            # Widget para mostrar factura
└── main.dart                        # Punto de entrada de la aplicación
```

## Características de la UI

- **Material Design 3**: Interfaz moderna y consistente
- **Responsive Design**: Adaptable a diferentes tamaños de pantalla
- **Dark/Light Theme**: Soporte para temas claro y oscuro
- **Loading States**: Indicadores de carga durante las operaciones
- **Error Handling**: Manejo de errores con mensajes informativos
- **Pull to Refresh**: Actualización de datos con gesto de deslizamiento


## Notas de Desarrollo

- **COMPLETAMENTE FUNCIONAL** con datos mock/locales para desarrollo
- **GraphQL**: Implementado con servicio mock que simula consultas reales
- **REST API**: Implementado con servicio mock que simula endpoints reales
- **Datos de Prueba**: Incluye 5 clientes y 6 facturas con datos realistas
- **Simulación de Red**: Incluye delays para simular latencia de red real
- Los controladores están implementados con GetX para una gestión eficiente del estado
- La interfaz sigue las guías de Material Design 3

## Contribución

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo `LICENSE` para más detalles.

## Soporte

Para soporte, contacta al equipo de desarrollo o crea un issue en el repositorio.

---

Desarrollado con Flutter
