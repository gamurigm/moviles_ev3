/// Modelo de negocio para verificar números capicúa (palíndromos)
class PalindromeModel {
  /// Verifica si un número es capicúa
  /// Un número es capicúa si se lee igual de izquierda a derecha
  /// que de derecha a izquierda
  static bool isPalindrome(int number) {
    final originalNumber = number;
    int reversedNumber = 0;

    // Invertir el número usando ciclo repetitivo
    while (number > 0) {
      int digit = number % 10; // Extraer último dígito
      reversedNumber =
          reversedNumber * 10 + digit; // Construir número invertido
      number = number ~/ 10; // Eliminar último dígito
    }

    // Comparar número original con invertido
    return originalNumber == reversedNumber;
  }

  /// Valida que el input sea un número válido
  static String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingrese un número';
    }
    final number = int.tryParse(value);
    if (number == null) {
      return 'Ingrese un número válido';
    }
    if (number < 0) {
      return 'El número debe ser positivo';
    }
    return null;
  }
}
