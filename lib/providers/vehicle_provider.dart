import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/vehicle.dart';

/// Provider que gestiona el estado de los vehículos
/// Implementa la carga desde JSON y persistencia en memoria
class VehicleProvider with ChangeNotifier {
  List<Vehicle> _vehicles = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Vehicle> get vehicles => _vehicles;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Obtiene SOLO los vehículos disponibles (no reservados)
  List<Vehicle> get availableVehicles {
    return _vehicles.where((v) => !v.isReserved && v.estaDisponible).toList();
  }

  /// Obtiene SOLO los vehículos reservados por el usuario
  List<Vehicle> get reservedVehicles {
    return _vehicles.where((v) => v.isReserved).toList();
  }

  /// Obtiene vehículos por categoría (solo disponibles)
  List<Vehicle> getVehiclesByCategory(String categoria) {
    if (categoria == 'Todos') {
      return availableVehicles;
    }
    return availableVehicles
        .where((v) => v.categoria == categoria)
        .toList();
  }

  /// Carga los datos iniciales desde el archivo JSON en assets
  Future<void> loadVehiclesFromAssets() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Cargar el archivo JSON desde assets
      final String jsonString = await rootBundle.loadString('assets/data.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> vehiclesJson = jsonData['vehicles'] as List<dynamic>;

      // Mapear a objetos Vehicle
      _vehicles = vehiclesJson
          .map((json) => Vehicle.fromJson(json as Map<String, dynamic>))
          .toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al cargar los vehículos: $e';
      _isLoading = false;
      notifyListeners();
      if (kDebugMode) {
        print(_errorMessage);
      }
    }
  }

  /// Alterna el estado de reserva de un vehículo (reservar/cancelar)
  void toggleReservation(String vehicleId) {
    final index = _vehicles.indexWhere((v) => v.id == vehicleId);
    
    if (index != -1) {
      final vehicle = _vehicles[index];
      
      // Solo permitir reservar si el vehículo está disponible
      if (!vehicle.isReserved && !vehicle.estaDisponible) {
        _errorMessage = 'Este vehículo no está disponible para reservar';
        notifyListeners();
        return;
      }

      // Crear copia con el estado de reserva invertido
      _vehicles[index] = vehicle.copyWith(isReserved: !vehicle.isReserved);
      
      _errorMessage = null;
      notifyListeners();
    }
  }

  /// Agrega un nuevo vehículo a la lista (publicación)
  void addVehicle(Vehicle vehicle) {
    _vehicles.add(vehicle);
    notifyListeners();
  }

  /// Elimina un vehículo por ID
  void removeVehicle(String vehicleId) {
    _vehicles.removeWhere((v) => v.id == vehicleId);
    notifyListeners();
  }

  /// Actualiza un vehículo existente
  void updateVehicle(Vehicle updatedVehicle) {
    final index = _vehicles.indexWhere((v) => v.id == updatedVehicle.id);
    if (index != -1) {
      _vehicles[index] = updatedVehicle;
      notifyListeners();
    }
  }

  /// Busca un vehículo por ID
  Vehicle? getVehicleById(String id) {
    try {
      return _vehicles.firstWhere((v) => v.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Limpia todos los vehículos (útil para testing)
  void clearVehicles() {
    _vehicles.clear();
    notifyListeners();
  }

  /// Genera un ID único para nuevos vehículos
  String generateVehicleId() {
    if (_vehicles.isEmpty) return '1';
    
    final ids = _vehicles.map((v) => int.tryParse(v.id) ?? 0).toList();
    final maxId = ids.reduce((a, b) => a > b ? a : b);
    return (maxId + 1).toString();
  }
}
