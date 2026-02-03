import 'package:flutter/foundation.dart';
import '../model/palindrome_model.dart';

/// Controlador para la pantalla de verificación de números capicúa
class PalindromeController extends ChangeNotifier {
  int _inputNumber = 0;
  bool _isPalindrome = false;
  bool _hasResult = false;

  // Getters
  int get inputNumber => _inputNumber;
  bool get isPalindrome => _isPalindrome;
  bool get hasResult => _hasResult;

  /// Verifica si el número ingresado es capicúa
  void check(int number) {
    _inputNumber = number;
    _isPalindrome = PalindromeModel.isPalindrome(number);
    _hasResult = true;
    notifyListeners();
  }

  /// Reinicia el estado del controlador
  void reset() {
    _inputNumber = 0;
    _isPalindrome = false;
    _hasResult = false;
    notifyListeners();
  }
}
