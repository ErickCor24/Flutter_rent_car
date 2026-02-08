## 📐 Arquitectura del Proyecto Rent-A-Car

### Patrón de Arquitectura
Este proyecto sigue una **arquitectura basada en capas** con separación de responsabilidades:

```
┌─────────────────────────────────────────┐
│          PRESENTATION LAYER             │
│  (Screens & Widgets - UI Components)    │
├─────────────────────────────────────────┤
│          DATA LAYER                     │
│  (Models & Mock Data - Data Sources)    │
└─────────────────────────────────────────┘
```

### 🏗️ Estructura de Carpetas Explicada

#### 📁 models/
Contiene los modelos de datos (Data Transfer Objects - DTOs):
- `vehicle.dart`: Clase Vehicle con propiedades, métodos de serialización (fromJson/toJson) y getters útiles

#### 📁 data/
Capa de datos que simula una API:
- `mock_data.dart`: Datos estáticos en formato JSON que simulan respuestas de servidor
- Incluye listas constantes para dropdowns (ciudades, países, géneros, tipos de licencia)
- Métodos helper para filtrado y búsqueda de vehículos

#### 📁 screens/
Pantallas completas de la aplicación (Stateful/Stateless Widgets):
```
login_screen.dart          → Autenticación
register_screen.dart       → Registro con validaciones OBLIGATORIAS
main_screen.dart           → Container con BottomNavigationBar
  ├── home_screen.dart     → Catálogo de vehículos
  ├── reservations_screen.dart → Gestión de reservas
  └── profile_screen.dart  → Perfil de usuario
```

#### 📁 widgets/
Componentes reutilizables (Composición de Widgets):
- `vehicle_card.dart`: Tarjeta de vehículo con imagen, specs y precio
- `category_chip.dart`: Chip filtrable con animación

---

### 🔄 Flujo de Datos

```
Usuario Interactúa
        ↓
    UI Widget (Screen)
        ↓
    Mock Data / Model
        ↓
    Actualización de Estado (setState)
        ↓
    Re-renderizado de UI
```

---

### 🎨 Widgets OBLIGATORIOS Implementados

#### 1. DropdownButtonFormField (Spinner)
**Ubicación:** `register_screen.dart`
```dart
// País
DropdownButtonFormField<String>(
  value: _paisSeleccionado,
  items: MockData.paises.map(...),
  onChanged: (value) => setState(...),
  validator: (value) => ...,
)

// Ciudad (OBLIGATORIO)
DropdownButtonFormField<String>(
  value: _ciudadSeleccionada,
  items: MockData.ciudades.map(...),
  onChanged: (value) => setState(...),
  validator: (value) => ...,
)
```

#### 2. RadioListTile
**Ubicación:** `register_screen.dart`
```dart
// Género (4 opciones)
RadioListTile<String>(
  title: Text(genero),
  value: genero,
  groupValue: _generoSeleccionado,
  onChanged: (value) => setState(...),
)

// Tipo de Licencia (3 tipos: A, B, C)
RadioListTile<String>(
  title: Text(entry.value),
  subtitle: Text('Tipo ${entry.key}'),
  value: entry.key,
  groupValue: _tipoLicenciaSeleccionado,
  onChanged: (value) => setState(...),
)
```

#### 3. CheckboxListTile
**Ubicación:** `register_screen.dart`
```dart
CheckboxListTile(
  title: Text('Acepto los Términos y Condiciones'),
  subtitle: Text('He leído y acepto la política de privacidad'),
  value: _aceptaTerminos,
  onChanged: (value) => setState(...),
  controlAffinity: ListTileControlAffinity.leading,
)
```

---

### 🎯 Material Design 3 - Implementación

#### Paleta de Colores
```dart
ColorScheme.fromSeed(
  seedColor: Color(0xFF1A237E),      // Azul Marino Profundo
  primary: Color(0xFF1A237E),
  secondary: Color(0xFF00BCD4),      // Cian/Turquesa
  background: Color(0xFFF5F5F5),
  surface: Colors.white,
)
```

#### Tipografía
- **Familia:** Roboto (por defecto en Material Design)
- **Jerarquía:** headlineLarge, headlineMedium, bodyLarge, bodyMedium

#### Componentes UI
- **Inputs:** Bordes redondeados (12px), padding consistente
- **Botones:** Elevados con sombras sutiles, bordes redondeados
- **Cards:** Elevation 2, border-radius 16px
- **Bottom Sheet:** Modal con handle y animación

---

### ✅ Validaciones Implementadas

#### Email
```dart
final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
if (!emailRegex.hasMatch(value)) {
  return 'Ingresa un email válido';
}
```

#### Contraseña
```dart
if (value.length < 6) {
  return 'La contraseña debe tener al menos 6 caracteres';
}
if (value != _passwordController.text) {
  return 'Las contraseñas no coinciden';
}
```

#### Campos Obligatorios
```dart
if (value == null || value.isEmpty) {
  return 'Este campo es obligatorio';
}
```

---

### 🔒 Gestión de Estado

Este proyecto utiliza **setState** (state management básico de Flutter):

- **Stateful Widgets** para pantallas con interacción
- **State local** en cada screen
- **Callbacks** para comunicación entre widgets

#### Ejemplo de Estado en RegisterScreen:
```dart
class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  
  // State variables
  String? _ciudadSeleccionada;
  String _generoSeleccionado = 'Masculino';
  bool _aceptaTerminos = false;
  
  @override
  void dispose() {
    // Limpiar controllers
    _nombreController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
```

---

### 🚀 Navegación

#### Stack-based Navigation
```dart
Navigator.pushNamed(context, '/register');
Navigator.pop(context);
Navigator.pushReplacementNamed(context, '/home');
Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
```

#### Rutas Definidas
```dart
routes: {
  '/login': (context) => LoginScreen(),
  '/register': (context) => RegisterScreen(),
  '/home': (context) => MainScreen(),
}
```

---

### 📊 Datos Mock - Estructura JSON

```json
{
  "id": "1",
  "marca": "Toyota",
  "modelo": "Corolla 2024",
  "precioPorDia": 45.00,
  "imagenUrl": "https://...",
  "estado": "disponible",
  "categoria": "economico",
  "capacidad": 5,
  "transmision": "Automática",
  "combustible": "Gasolina"
}
```

---

### 🧩 Composición de Widgets

#### Ejemplo: VehicleCard
```
VehicleCard
├── Card (Container)
│   ├── InkWell (Gestures)
│   │   ├── Stack (Image + Badges)
│   │   │   ├── Image.network
│   │   │   ├── CategoryBadge (Positioned)
│   │   │   └── StatusBadge (Positioned)
│   │   └── Padding
│   │       ├── Text (Título)
│   │       ├── Row (Especificaciones)
│   │       └── Row (Precio + Botón)
```

---

### 📱 Responsividad

- **MediaQuery** para tamaños adaptativos
- **Flexible/Expanded** para layouts flexibles
- **SingleChildScrollView** para contenido largo
- **ListView.builder** para listas eficientes

---

### 🔮 Extensibilidad Futura

Para escalar la aplicación:

1. **State Management Avanzado**
   - Provider / Riverpod
   - BLoC Pattern
   - GetX

2. **Backend Integration**
   - HTTP package (dio)
   - REST API calls
   - JSON serialization

3. **Persistencia Local**
   - SharedPreferences
   - SQLite (sqflite)
   - Hive

4. **Autenticación Real**
   - Firebase Auth
   - JWT Tokens
   - OAuth

---

### 📝 Convenciones de Código

- **Nombres:** camelCase para variables, PascalCase para clases
- **Constantes:** const cuando sea posible (optimización)
- **Widgets privados:** Prefijo _ para uso interno
- **Comentarios:** Explicativos en secciones complejas
- **Formato:** `flutter format .` para consistencia

---

## ✨ Características Destacadas

1. ✅ **Validaciones en tiempo real**
2. ✅ **Feedback visual inmediato**
3. ✅ **Animaciones fluidas**
4. ✅ **Código modular y reutilizable**
5. ✅ **Material Design 3 completo**
6. ✅ **Navegación intuitiva**
7. ✅ **Manejo de errores**
8. ✅ **UI/UX profesional**

---

**Desarrollado siguiendo las mejores prácticas de Flutter Development** 🚀
