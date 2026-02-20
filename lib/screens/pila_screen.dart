import 'package:flutter/material.dart';
import '../widgets/shared_widgets.dart';

// ============================================================================
// PANTALLA: PILA (Stack)
// ============================================================================
//
// Estructura: List<String> usada como Pila — LIFO (Last In, First Out)
//
// Mapeo de operaciones:
//   push(x)   → lista.add(x)          Insertar en el tope     O(1)
//   pop()     → lista.removeLast()    Extraer del tope        O(1)
//   peek()    → lista.last            Ver el tope sin extraer O(1)
//   isEmpty() → lista.isEmpty         Verificar si está vacía O(1)
// ============================================================================

class PilaScreen extends StatefulWidget {
  const PilaScreen({super.key});

  @override
  State<PilaScreen> createState() => _PilaScreenState();
}

class _PilaScreenState extends State<PilaScreen> {
  static const Color _color = Colors.deepOrange;

  // ✅ PILA: implementada con List<String> — LIFO
  final List<String> pila = [];

  String _resultado = 'Presiona una operación para ver el resultado aquí.';

  void _setResultado(String msg) => setState(() => _resultado = msg);

  // ==========================================================================
  // OPERACIONES
  // ==========================================================================

  // 1. push(x) — Insertar en el tope
  void _push() {
    _pedirTexto((x) {
      setState(() {
        pila.add(x); // add() actúa como PUSH
        _resultado =
            'push("$x")  →  pila.add("$x")\n'
            '→ "$x" apilado en el tope.\n\n'
            'pila = $pila   ← tope: "${pila.last}"';
      });
    });
  }

  // 2. pop() — Extraer del tope
  void _pop() {
    if (pila.isEmpty) {
      _setResultado(
          'pop()  →  pila.removeLast()\n'
          '→ Error: Stack Underflow — la pila está vacía.');
      return;
    }
    setState(() {
      final extraido = pila.removeLast(); // removeLast() actúa como POP
      _resultado =
          'pop()  →  pila.removeLast()\n'
          '→ Se extrajo "$extraido" del tope.\n\n'
          'pila = $pila';
    });
  }

  // 3. peek() — Ver el tope sin extraer
  void _peek() {
    if (pila.isEmpty) {
      _setResultado(
          'peek()  →  pila.last\n'
          '→ La pila está vacía.');
      return;
    }
    _setResultado(
        'peek()  →  pila.last\n'
        '→ El elemento en el tope es "${pila.last}".\n'
        '   (No se extrae, solo se consulta)');
  }

  // 4. isEmpty() — Verificar si está vacía
  void _isEmpty() {
    _setResultado(
      pila.isEmpty
          ? 'isEmpty()  →  pila.isEmpty\n→ true: la pila está vacía.'
          : 'isEmpty()  →  pila.isEmpty\n→ false: la pila tiene ${pila.length} elemento(s).',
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
        title: const Text('push(x)'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
              labelText: 'Elemento a apilar',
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
        title: const Text('Pila  —  Stack (LIFO)'),
        backgroundColor: _color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Visualización de la pila
            _VisualizacionPila(pila: pila, color: _color),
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
                        metodo: 'push(x)',
                        descripcion: 'Insertar elemento en el tope',
                        color: _color,
                        onPressed: _push),
                    BotonOperacion(
                        metodo: 'pop()',
                        descripcion: 'Extraer elemento del tope',
                        color: _color,
                        onPressed: _pop),
                    BotonOperacion(
                        metodo: 'peek()',
                        descripcion: 'Ver el tope sin extraerlo',
                        color: _color,
                        onPressed: _peek),
                    BotonOperacion(
                        metodo: 'isEmpty()',
                        descripcion: 'Verificar si la pila está vacía',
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
// Widget de visualización de la pila
// ============================================================================
class _VisualizacionPila extends StatelessWidget {
  final List<String> pila;
  final Color color;
  const _VisualizacionPila({required this.pila, required this.color});

  @override
  Widget build(BuildContext context) {
    final invertida = pila.reversed.toList(); // mostramos el tope arriba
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
              Icon(Icons.layers, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                'Pila  (${pila.length} elementos)  —  LIFO',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (pila.isEmpty)
            const Text('[ vacía ]', style: TextStyle(color: Colors.grey))
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('↑  TOPE',
                    style: TextStyle(
                        fontSize: 11,
                        color: color,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                ...invertida.asMap().entries.map((e) {
                  final esTope = e.key == 0;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 3),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: esTope
                          ? color
                          : color.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(e.value,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ),
                        if (esTope)
                          const Text('← tope',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 2),
                Text('↓  BASE',
                    style: TextStyle(
                        fontSize: 11, color: Colors.grey[500])),
              ],
            ),
        ],
      ),
    );
  }
}
