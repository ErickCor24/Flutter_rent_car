/// Modelo de datos para los vehículos
class Vehicle {
  final String id;
  final String marca;
  final String modelo;
  final double precioPorDia;
  final String imagenUrl;
  final String estado; // 'disponible', 'reservado', 'mantenimiento'
  final String categoria; // 'economico', 'suv', 'lujo', 'deportivo'
  final int capacidad;
  final String transmision;
  final String combustible;
  final bool isReserved; // Estado de reserva para el usuario actual

  Vehicle({
    required this.id,
    required this.marca,
    required this.modelo,
    required this.precioPorDia,
    required this.imagenUrl,
    required this.estado,
    required this.categoria,
    required this.capacidad,
    required this.transmision,
    required this.combustible,
    this.isReserved = false,
  });

  /// Crear instancia desde JSON
  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as String,
      marca: json['marca'] as String,
      modelo: json['modelo'] as String,
      precioPorDia: (json['precioPorDia'] as num).toDouble(),
      imagenUrl: json['imagenUrl'] as String,
      estado: json['estado'] as String,
      categoria: json['categoria'] as String,
      capacidad: json['capacidad'] as int,
      transmision: json['transmision'] as String,
      combustible: json['combustible'] as String,
      isReserved: json['isReserved'] as bool? ?? false,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'marca': marca,
      'modelo': modelo,
      'precioPorDia': precioPorDia,
      'imagenUrl': imagenUrl,
      'estado': estado,
      'categoria': categoria,
      'capacidad': capacidad,
      'transmision': transmision,
      'combustible': combustible,
      'isReserved': isReserved,
    };
  }

  /// Crear copia con campos modificados
  Vehicle copyWith({
    String? id,
    String? marca,
    String? modelo,
    double? precioPorDia,
    String? imagenUrl,
    String? estado,
    String? categoria,
    int? capacidad,
    String? transmision,
    String? combustible,
    bool? isReserved,
  }) {
    return Vehicle(
      id: id ?? this.id,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
      precioPorDia: precioPorDia ?? this.precioPorDia,
      imagenUrl: imagenUrl ?? this.imagenUrl,
      estado: estado ?? this.estado,
      categoria: categoria ?? this.categoria,
      capacidad: capacidad ?? this.capacidad,
      transmision: transmision ?? this.transmision,
      combustible: combustible ?? this.combustible,
      isReserved: isReserved ?? this.isReserved,
    );
  }

  /// Obtener precio formateado
  String get precioFormateado => '\$${precioPorDia.toStringAsFixed(2)}/día';

  /// Verificar disponibilidad
  bool get estaDisponible => estado == 'disponible';
}
