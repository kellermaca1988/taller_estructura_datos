import 'package:flutter/material.dart';
import 'lista_screen.dart';
import 'pila_screen.dart';
import 'cola_screen.dart';

// ============================================================================
// MENÚ PRINCIPAL
// ============================================================================
// Permite al usuario elegir qué estructura de datos quiere explorar.
// ============================================================================

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estructuras de Datos'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Selecciona una estructura para explorar sus operaciones:',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // ── Lista ──────────────────────────────────────────────────────────
          _TarjetaEstructura(
            titulo: 'Lista',
            tipo: 'List<E>',
            descripcion:
                'Colección ordenada con acceso por índice. '
                'Permite agregar, insertar y eliminar en cualquier posición.',
            icono: Icons.list_alt,
            color: Colors.blue,
            operaciones: const [
              'add(x)',
              'insert(i, x)',
              'removeAt(i)',
              'remove(x)',
              'length',
              'sort()',
              'reversed',
            ],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ListaScreen()),
            ),
          ),

          const SizedBox(height: 16),

          // ── Pila ───────────────────────────────────────────────────────────
          _TarjetaEstructura(
            titulo: 'Pila',
            tipo: 'Stack  —  LIFO',
            descripcion:
                'El último en entrar es el primero en salir. '
                'Usada en historial de navegación, deshacer acciones y recursión.',
            icono: Icons.layers,
            color: Colors.deepOrange,
            operaciones: const ['push(x)', 'pop()', 'peek()', 'isEmpty()'],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PilaScreen()),
            ),
          ),

          const SizedBox(height: 16),

          // ── Cola ───────────────────────────────────────────────────────────
          _TarjetaEstructura(
            titulo: 'Cola',
            tipo: 'Queue  —  FIFO',
            descripcion:
                'El primero en entrar es el primero en salir. '
                'Usada en colas de impresión, atención al cliente y scheduling.',
            icono: Icons.queue,
            color: Colors.teal,
            operaciones: const ['enqueue(x)', 'dequeue()', 'peek()', 'isEmpty()'],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ColaScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// Tarjeta de estructura de datos
// ============================================================================
class _TarjetaEstructura extends StatelessWidget {
  final String titulo;
  final String tipo;
  final String descripcion;
  final IconData icono;
  final Color color;
  final List<String> operaciones;
  final VoidCallback onTap;

  const _TarjetaEstructura({
    required this.titulo,
    required this.tipo,
    required this.descripcion,
    required this.icono,
    required this.color,
    required this.operaciones,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Encabezado
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icono, color: color, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(titulo,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: color,
                            )),
                        Text(tipo,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontFamily: 'Courier New',
                            )),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: color, size: 16),
                ],
              ),
              const SizedBox(height: 12),

              // Descripción
              Text(descripcion,
                  style: TextStyle(fontSize: 13, color: Colors.grey[700])),
              const SizedBox(height: 12),

              // Chips con los métodos disponibles
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: operaciones
                    .map((op) => Chip(
                          label: Text(op,
                              style: const TextStyle(
                                fontFamily: 'Courier New',
                                fontSize: 11,
                              )),
                          backgroundColor: color.withValues(alpha: 0.1),
                          side: BorderSide(
                              color: color.withValues(alpha: 0.3)),
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
