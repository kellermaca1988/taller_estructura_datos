import 'package:flutter/material.dart';

// ============================================================================
// Widgets reutilizables para las pantallas de estructuras de datos
// ============================================================================

/// Botón que muestra el nombre del método y su descripción.
class BotonOperacion extends StatelessWidget {
  final String metodo;
  final String descripcion;
  final Color color;
  final VoidCallback onPressed;

  const BotonOperacion({
    super.key,
    required this.metodo,
    required this.descripcion,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: color.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              // Nombre del método (estilo código)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  metodo,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Courier New',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Descripción
              Expanded(
                child: Text(
                  descripcion,
                  style: TextStyle(fontSize: 13, color: Colors.grey[800]),
                ),
              ),
              Icon(Icons.play_circle_outline, color: color, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Caja que muestra el resultado de la última operación ejecutada.
class ResultadoBox extends StatelessWidget {
  final String resultado;
  const ResultadoBox({super.key, required this.resultado});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.output, size: 16),
              SizedBox(width: 6),
              Text('Resultado',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            resultado,
            style: const TextStyle(fontFamily: 'Courier New', fontSize: 13),
          ),
        ],
      ),
    );
  }
}
