import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_button.dart';
import '../controller/travel_cost_controller.dart';
import '../model/travel_cost_model.dart';

/// Pantalla para calcular el costo de viaje escolar
class TravelCostScreen extends StatefulWidget {
  const TravelCostScreen({super.key});

  @override
  State<TravelCostScreen> createState() => _TravelCostScreenState();
}

class _TravelCostScreenState extends State<TravelCostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentsController = TextEditingController();
  final _controller = TravelCostController();

  @override
  void dispose() {
    _studentsController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final numStudents = int.parse(_studentsController.text);
      _controller.calculate(numStudents);
    }
  }

  void _clear() {
    _studentsController.clear();
    _controller.reset();
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cálculo de Costo de Viaje')),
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
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppTheme.primaryColor,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Reglas de Costo',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildPriceRule('100+ alumnos', '\$65.00 por alumno'),
                          _buildPriceRule(
                            '50-99 alumnos',
                            '\$70.00 por alumno',
                          ),
                          _buildPriceRule(
                            '30-49 alumnos',
                            '\$95.00 por alumno',
                          ),
                          _buildPriceRule(
                            '< 30 alumnos',
                            '\$4,000.00 costo fijo',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Input de número de alumnos
                  TextFormField(
                    controller: _studentsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Número de Alumnos',
                      hintText: 'Ingrese la cantidad de alumnos',
                      prefixIcon: Icon(Icons.people),
                    ),
                    validator: TravelCostModel.validateStudents,
                  ),
                  const SizedBox(height: 24),

                  // Botones
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Calcular',
                          icon: Icons.calculate,
                          onPressed: _calculate,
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

                  // Resultados
                  if (_controller.hasCalculated) ...[
                    const SizedBox(height: 32),
                    const Text(
                      'Resultados',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Costo por alumno
                    _buildResultCard(
                      icon: Icons.person,
                      title: 'Costo por Alumno',
                      value:
                          '\$${_controller.costPerStudent.toStringAsFixed(2)}',
                      color: AppTheme.accentColor,
                    ),

                    // Costo total
                    _buildResultCard(
                      icon: Icons.attach_money,
                      title: 'Costo Total',
                      value: '\$${_controller.totalCost.toStringAsFixed(2)}',
                      color: AppTheme.secondaryColor,
                    ),

                    // Información adicional
                    _buildResultCard(
                      icon: Icons.groups,
                      title: 'Total de Alumnos',
                      value: '${_controller.numStudents}',
                      color: AppTheme.primaryColor,
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPriceRule(String condition, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 16, color: AppTheme.accentColor),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black87, fontSize: 14),
                children: [
                  TextSpan(
                    text: '$condition: ',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  TextSpan(text: price),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 3,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
