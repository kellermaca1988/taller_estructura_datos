import 'dart:collection';
import 'package:flutter/material.dart';
import '../widgets/shared_widgets.dart';

// ============================================================================
// PANTALLA: COLA (Queue)
// ============================================================================
//
// Estructura: Queue<String> de dart:collection — FIFO (First In, First Out)
//
// Operaciones:
//   enqueue(x) → cola.add(x)           Insertar al final       O(1)
//   dequeue()  → cola.removeFirst()    Extraer del frente      O(1)
//   peek()     → cola.first            Ver el frente sin sacar O(1)
//   isEmpty()  → cola.isEmpty          Verificar si está vacía O(1)
// ============================================================================

class ColaScreen extends StatefulWidget {
  const ColaScreen({super.key});

  @override
  State<ColaScreen> createState() => _ColaScreenState();
}

class _ColaScreenState extends State<ColaScreen> {
  static const Color _color = Colors.teal;

  // ✅ COLA: Queue<String> de dart:collection — FIFO
  final Queue<String> cola = Queue<String>();

  String _resultado = 'Presiona una operación para ver el resultado aquí.';

  void _setResultado(String msg) => setState(() => _resultado = msg);

  String get _colaStr =>
      'cola = ${cola.toList()}\n'
      'frente → "${cola.isNotEmpty ? cola.first : 'vacía'}"';

  // ==========================================================================
  // OPERACIONES
  // ==========================================================================

  // 1. enqueue(x) — Insertar al final
  void _enqueue() {
    _pedirTexto((x) {
      setState(() {
        cola.add(x); // add() actúa como ENQUEUE
        _resultado =
            'enqueue("$x")  →  cola.add("$x")\n'
            '→ "$x" agregado al final de la cola.\n\n'
            '$_colaStr';
      });
    });
  }

  // 2. dequeue() — Extraer del frente
  void _dequeue() {
    if (cola.isEmpty) {
      _setResultado(
          'dequeue()  →  cola.removeFirst()\n'
          '→ Error: Queue Underflow — la cola está vacía.');
      return;
    }
    setState(() {
      final extraido = cola.removeFirst(); // removeFirst() actúa como DEQUEUE
      _resultado =
          'dequeue()  →  cola.removeFirst()\n'
          '→ Se extrajo "$extraido" del frente.\n\n'
          'cola = ${cola.toList()}';
    });
  }

  // 3. peek() — Ver el frente sin extraer
  void _peek() {
    if (cola.isEmpty) {
      _setResultado(
          'peek()  →  cola.first\n'
          '→ La cola está vacía.');
      return;
    }
    _setResultado(
        'peek()  →  cola.first\n'
        '→ El elemento al frente es "${cola.first}".\n'
        '   (No se extrae, solo se consulta)');
  }

  // 4. isEmpty() — Verificar si está vacía
  void _isEmpty() {
    _setResultado(
      cola.isEmpty
          ? 'isEmpty()  →  cola.isEmpty\n→ true: la cola está vacía.'
          : 'isEmpty()  →  cola.isEmpty\n→ false: la cola tiene ${cola.length} elemento(s).',
    );
  }

  // ==========================================================================
  // DIÁLOGO
  // ==========================================================================

  void _pedirTexto(void Function(String) cb) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('enqueue(x)'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
              labelText: 'Elemento a encolar',
              border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                Navigator.pop(context);
                cb(ctrl.text.trim());
              }
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  // ==========================================================================
  // BUILD
  // ==========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cola  —  Queue (FIFO)'),
        backgroundColor: _color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Visualización de la cola
            _VisualizacionCola(cola: cola, color: _color),
            const SizedBox(height: 16),

            // Operaciones + resultado
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Operaciones',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 8),
                    BotonOperacion(
                        metodo: 'enqueue(x)',
                        descripcion: 'Insertar elemento al final de la cola',
                        color: _color,
                        onPressed: _enqueue),
                    BotonOperacion(
                        metodo: 'dequeue()',
                        descripcion: 'Extraer elemento del frente de la cola',
                        color: _color,
                        onPressed: _dequeue),
                    BotonOperacion(
                        metodo: 'peek()',
                        descripcion: 'Ver el frente sin extraerlo',
                        color: _color,
                        onPressed: _peek),
                    BotonOperacion(
                        metodo: 'isEmpty()',
                        descripcion: 'Verificar si la cola está vacía',
                        color: _color,
                        onPressed: _isEmpty),
                    const SizedBox(height: 16),
                    ResultadoBox(resultado: _resultado),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// Widget de visualización de la cola
// ============================================================================
class _VisualizacionCola extends StatelessWidget {
  final Queue<String> cola;
  final Color color;
  const _VisualizacionCola({required this.cola, required this.color});

  @override
  Widget build(BuildContext context) {
    final lista = cola.toList();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.queue, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                'Cola  (${cola.length} elementos)  —  FIFO',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (cola.isEmpty)
            const Text('[ vacía ]', style: TextStyle(color: Colors.grey))
          else
            Row(
              children: [
                // Etiqueta FRENTE
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('FRENTE',
                        style: TextStyle(
                            fontSize: 10,
                            color: color,
                            fontWeight: FontWeight.bold)),
                    Icon(Icons.arrow_forward, size: 16, color: color),
                  ],
                ),
                const SizedBox(width: 8),

                // Elementos de la cola
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: lista.asMap().entries.map((e) {
                        final esPrimero = e.key == 0;
                        return Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: esPrimero
                                  ? color
                                  : color.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              e.value,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Etiqueta FINAL
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('FINAL',
                        style: TextStyle(
                            fontSize: 10, color: Colors.grey[500])),
                    Icon(Icons.arrow_back,
                        size: 16, color: Colors.grey[400]),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}
