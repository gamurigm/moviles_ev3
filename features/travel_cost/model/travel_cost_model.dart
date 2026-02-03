/// Modelo de negocio para el cálculo de costos de viaje
class TravelCostModel {
  /// Calcula el costo por alumno según las reglas de negocio:
  /// - 100+ alumnos: $65.00
  /// - 50-99 alumnos: $70.00
  /// - 30-49 alumnos: $95.00
  /// - <30 alumnos: Costo fijo de $4000.00 dividido entre alumnos
  static double calculateCostPerStudent(int numStudents) {
    if (numStudents >= 100) {
      return 65.0;
    } else if (numStudents >= 50) {
      return 70.0;
    } else if (numStudents >= 30) {
      return 95.0;
    } else {
      // Menos de 30: costo fijo de $4000
      return 4000.0 / numStudents;
    }
  }

  /// Calcula el costo total a pagar a la compañía
  static double calculateTotalCost(int numStudents) {
    if (numStudents >= 30) {
      // Para 30 o más alumnos, se multiplica el costo por alumno
      return calculateCostPerStudent(numStudents) * numStudents;
    } else {
      // Para menos de 30, el costo total es fijo
      return 4000.0;
    }
  }

  /// Valida que el número de estudiantes sea válido
  static String? validateStudents(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingrese el número de alumnos';
    }
    final number = int.tryParse(value);
    if (number == null) {
      return 'Ingrese un número válido';
    }
    if (number <= 0) {
      return 'El número debe ser mayor a 0';
    }
    return null;
  }
}
