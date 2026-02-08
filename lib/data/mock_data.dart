import '../models/vehicle.dart';

/// Datos simulados de vehículos (Mock API)
class MockData {
  // JSON simulado con vehículos
  static const List<Map<String, dynamic>> vehiclesJson = [
    {
      'id': '1',
      'marca': 'Toyota',
      'modelo': 'Corolla 2024',
      'precioPorDia': 45.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1623869675781-80aa31dc2122?w=800',
      'estado': 'disponible',
      'categoria': 'economico',
      'capacidad': 5,
      'transmision': 'Automática',
      'combustible': 'Gasolina',
    },
    {
      'id': '2',
      'marca': 'Honda',
      'modelo': 'CR-V 2024',
      'precioPorDia': 65.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800',
      'estado': 'disponible',
      'categoria': 'suv',
      'capacidad': 7,
      'transmision': 'Automática',
      'combustible': 'Híbrido',
    },
    {
      'id': '3',
      'marca': 'Mercedes-Benz',
      'modelo': 'Clase C 2024',
      'precioPorDia': 120.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800',
      'estado': 'disponible',
      'categoria': 'lujo',
      'capacidad': 5,
      'transmision': 'Automática',
      'combustible': 'Gasolina Premium',
    },
    {
      'id': '4',
      'marca': 'Ford',
      'modelo': 'Mustang GT 2024',
      'precioPorDia': 95.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1584345604476-8ec5f5d8e37e?w=800',
      'estado': 'reservado',
      'categoria': 'deportivo',
      'capacidad': 4,
      'transmision': 'Manual',
      'combustible': 'Gasolina Premium',
    },
    {
      'id': '5',
      'marca': 'Hyundai',
      'modelo': 'Elantra 2024',
      'precioPorDia': 40.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1619767886558-efdc259cde1a?w=800',
      'estado': 'disponible',
      'categoria': 'economico',
      'capacidad': 5,
      'transmision': 'Automática',
      'combustible': 'Gasolina',
    },
    {
      'id': '6',
      'marca': 'Tesla',
      'modelo': 'Model 3 2024',
      'precioPorDia': 85.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=800',
      'estado': 'disponible',
      'categoria': 'lujo',
      'capacidad': 5,
      'transmision': 'Automática',
      'combustible': 'Eléctrico',
    },
    {
      'id': '7',
      'marca': 'Jeep',
      'modelo': 'Wrangler 2024',
      'precioPorDia': 75.00,
      'imagenUrl': 'https://images.unsplash.com/photo-1606220838315-056192d5e927?w=800',
      'estado': 'mantenimiento',
      'categoria': 'suv',
      'capacidad': 5,
      'transmision': 'Automática',
      'combustible': 'Diésel',
    },
  ];

  /// Obtener lista de vehículos parseados
  static List<Vehicle> getVehicles() {
    return vehiclesJson.map((json) => Vehicle.fromJson(json)).toList();
  }

  /// Obtener vehículos disponibles
  static List<Vehicle> getAvailableVehicles() {
    return getVehicles().where((v) => v.estaDisponible).toList();
  }

  /// Obtener vehículo por ID
  static Vehicle? getVehicleById(String id) {
    try {
      return getVehicles().firstWhere((v) => v.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtener vehículos por categoría
  static List<Vehicle> getVehiclesByCategory(String categoria) {
    return getVehicles().where((v) => v.categoria == categoria).toList();
  }

  // Datos para dropdowns y formularios
  static const List<String> ciudades = [
    'Madrid',
    'Barcelona',
    'Valencia',
    'Sevilla',
    'Bilbao',
    'Málaga',
    'Zaragoza',
  ];

  static const List<String> paises = [
    'España',
    'México',
    'Argentina',
    'Colombia',
    'Chile',
  ];

  static const Map<String, String> tiposLicencia = {
    'B': 'Licencia tipo B (Automóvil)',
    'A': 'Licencia tipo A (Motocicleta)',
    'C': 'Licencia tipo C (Camión)',
  };

  static const List<String> generos = [
    'Masculino',
    'Femenino',
    'Otro',
    'Prefiero no decir',
  ];
}
