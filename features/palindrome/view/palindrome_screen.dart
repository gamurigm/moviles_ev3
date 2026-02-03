import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../controller/palindrome_controller.dart';
import '../model/palindrome_model.dart';

/// Pantalla para verificar si un número es capicúa
class PalindromeScreen extends StatefulWidget {
  const PalindromeScreen({super.key});

  @override
  State<PalindromeScreen> createState() => _PalindromeScreenState();
}

class _PalindromeScreenState extends State<PalindromeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _numberController = TextEditingController();
  final _controller = PalindromeController();

  @override
  void dispose() {
    _numberController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _check() {
    if (_formKey.currentState!.validate()) {
      final number = int.parse(_numberController.text);
      _controller.check(number);
    }
  }

  void _clear() {
    _numberController.clear();
    _controller.reset();
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verificador de Capicúa')),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Descripción
                  Card(
                    color: AppTheme.secondaryColor.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppTheme.secondaryColor,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                '¿Qué es un número capicúa?',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Un número capicúa (o palíndromo) es aquel que se lee igual de izquierda a derecha que de derecha a izquierda.',
                            style: TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 12),
                          _buildExample('121', true),
                          _buildExample('1331', true),
                          _buildExample('123', false),
                          _buildExample('456', false),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Input de número
                  TextFormField(
                    controller: _numberController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Número a Verificar',
                      hintText: 'Ingrese un número',
                      prefixIcon: Icon(Icons.numbers),
                    ),
                    validator: PalindromeModel.validateNumber,
                  ),
                  const SizedBox(height: 24),

                  // Botones
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Verificar',
                          icon: Icons.check_circle,
                          onPressed: _check,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          text: 'Limpiar',
                          icon: Icons.clear,
                          backgroundColor: Colors.grey,
                          onPressed: _clear,
                        ),
                      ),
                    ],
                  ),

                  // Resultado
                  if (_controller.hasResult) ...[
                    const SizedBox(height: 32),
                    _buildResultCard(),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExample(String number, bool isPalindrome) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(
            isPalindrome ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: isPalindrome ? AppTheme.accentColor : AppTheme.errorColor,
          ),
          const SizedBox(width: 8),
          Text(
            '$number ${isPalindrome ? "ES" : "NO es"} capicúa',
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    final isPalindrome = _controller.isPalindrome;
    final color = isPalindrome ? AppTheme.accentColor : AppTheme.errorColor;
    final icon = isPalindrome ? Icons.check_circle : Icons.cancel;
    final title = isPalindrome ? 'ES CAPICÚA' : 'NO ES CAPICÚA';
    final message = isPalindrome
        ? 'El número ${_controller.inputNumber} se lee igual en ambos sentidos'
        : 'El número ${_controller.inputNumber} NO se lee igual en ambos sentidos';

    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.15), color.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // Icono grande
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, size: 64, color: Colors.white),
            ),
            const SizedBox(height: 20),

            // Número verificado
            Text(
              '${_controller.inputNumber}',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),

            // Resultado
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),

            // Mensaje
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
