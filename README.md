# 🚗 Rent-A-Car App

Aplicación móvil profesional de alquiler de vehículos desarrollada con Flutter y Material Design 3.

## 📱 Características

### ✅ Funcionalidades Implementadas

- **Autenticación completa** con Login y Registro
- **Validación en tiempo real** de formularios
- **Navegación con BottomNavigationBar** (3 pestañas: Inicio, Mis Reservas, Mi Perfil)
- **Catálogo de vehículos** con filtros por categoría
- **Detalles de vehículos** en modal bottom sheet
- **Sistema de reservas** con gestión completa
- **Perfil de usuario** con estadísticas y opciones

### 🎨 Diseño UI/UX

- **Material Design 3** moderno y limpio
- **Paleta de colores:**
  - Primario: Azul Marino Profundo (#1A237E)
  - Secundario: Cian/Turquesa (#00BCD4)
  - Fondo: Blanco/Gris claro
- **Tipografía:** Roboto
- **Animaciones** y transiciones fluidas

## 📂 Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada y configuración del tema
├── models/
│   └── vehicle.dart            # Modelo de datos Vehicle
├── data/
│   └── mock_data.dart          # Datos simulados (Mock API)
├── screens/
│   ├── login_screen.dart       # Pantalla de inicio de sesión
│   ├── register_screen.dart    # Pantalla de registro (con validaciones)
│   ├── main_screen.dart        # Contenedor con BottomNavigationBar
│   ├── home_screen.dart        # Pantalla principal con catálogo
│   ├── reservations_screen.dart # Pantalla de reservas activas
│   └── profile_screen.dart     # Pantalla de perfil de usuario
└── widgets/
    ├── vehicle_card.dart       # Tarjeta reutilizable de vehículo
    └── category_chip.dart      # Chip de categoría filtrable
```

## 🎯 Widgets Obligatorios Implementados

### En RegisterScreen:

1. **DropdownButtonFormField** 
   - Selección de País
   - Selección de Ciudad (obligatorio)

2. **RadioListTile** 
   - Selección de Género (4 opciones)
   - Tipo de Licencia de Conducir (3 tipos: A, B, C)

3. **CheckboxListTile** 
   - Aceptar Términos y Condiciones (obligatorio)

### Validaciones Incluidas:
- Email con expresión regular
- Contraseñas coincidentes
- Campos obligatorios
- Longitud mínima
- Validación de teléfono

## 🚀 Instalación y Ejecución

### Prerrequisitos
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio o VS Code
- Emulador o dispositivo físico

### Pasos:

1. **Instalar dependencias:**
```bash
flutter pub get
```

2. **Verificar dispositivos disponibles:**
```bash
flutter devices
```

3. **Ejecutar la aplicación:**
```bash
flutter run
```

4. **Ejecutar en modo release:**
```bash
flutter run --release
```

## 📊 Datos de Prueba

La aplicación utiliza datos simulados en `mock_data.dart` con:
- **7 vehículos** de diferentes categorías
- **7 ciudades** disponibles
- **5 países** para selección
- **4 géneros** para el registro
- **3 tipos de licencia** de conducir

### Categorías de Vehículos:
- 🟢 Económico
- 🟠 SUV
- 🟣 Lujo
- 🔴 Deportivo

## 🔧 Tecnologías Utilizadas

- **Flutter** 3.x
- **Dart** 3.x
- **Material Design 3**
- **Arquitectura basada en widgets**

## 📱 Flujo de la Aplicación

1. **Login Screen** → Usuario inicia sesión
2. **Register Screen** → Nuevo usuario se registra (con todos los widgets obligatorios)
3. **Main Screen** → Navegación con BottomNavigationBar
   - **Home**: Explorar y reservar vehículos disponibles
   - **Mis Reservas**: Ver y gestionar reservas activas
   - **Mi Perfil**: Información personal y configuración

## 🎨 Capturas de Funcionalidades

### Formulario de Registro
- ✅ Validación en tiempo real
- ✅ Dropdown para Ciudad y País
- ✅ Radio buttons para Género y Tipo de Licencia
- ✅ Checkbox para Términos y Condiciones
- ✅ Toggle de visibilidad de contraseña

### Home Screen
- ✅ Filtros por categoría
- ✅ Tarjetas de vehículos con información completa
- ✅ Modal de detalles con especificaciones
- ✅ Precio por día visible
- ✅ Estados de disponibilidad

### Reservations Screen
- ✅ Lista de reservas activas
- ✅ Información detallada (fechas, precio total)
- ✅ Opciones de cancelación
- ✅ Números de reserva únicos

### Profile Screen
- ✅ Información del usuario
- ✅ Estadísticas de reservas
- ✅ Opciones de configuración
- ✅ Cierre de sesión

## 🔒 Seguridad y Validaciones

- Validación de email con regex
- Contraseñas con longitud mínima de 6 caracteres
- Confirmación de contraseña
- Validación de teléfono
- Validación de campos obligatorios
- Términos y condiciones obligatorios

## 🌐 Próximas Mejoras

- [ ] Integración con API REST real
- [ ] Autenticación con Firebase
- [ ] Pasarela de pagos
- [ ] Mapa de ubicaciones
- [ ] Notificaciones push
- [ ] Modo oscuro
- [ ] Internacionalización (i18n)
- [ ] Tests unitarios y de integración

## 👨‍💻 Desarrollador

Aplicación creada siguiendo las mejores prácticas de Flutter y Material Design 3.

---

**Nota:** Esta aplicación utiliza datos simulados. Para producción, integrar con una API backend real.
