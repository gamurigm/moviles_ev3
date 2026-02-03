import 'package:flutter/foundation.dart';
import '../model/travel_cost_model.dart';

/// Controlador para la pantalla de cálculo de costos de viaje
class TravelCostController extends ChangeNotifier {
  int _numStudents = 0;
  double _costPerStudent = 0.0;
  double _totalCost = 0.0;
  bool _hasCalculated = false;

  // Getters
  int get numStudents => _numStudents;
  double get costPerStudent => _costPerStudent;
  double get totalCost => _totalCost;
  bool get hasCalculated => _hasCalculated;

  /// Calcula los costos basándose en el número de estudiantes
  void calculate(int students) {
    _numStudents = students;
    _costPerStudent = TravelCostModel.calculateCostPerStudent(students);
    _totalCost = TravelCostModel.calculateTotalCost(students);
    _hasCalculated = true;
    notifyListeners();
  }

  /// Reinicia el estado del controlador
  void reset() {
    _numStudents = 0;
    _costPerStudent = 0.0;
    _totalCost = 0.0;
    _hasCalculated = false;
    notifyListeners();
  }
}
