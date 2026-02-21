import 'package:flutter/material.dart';
import '../widgets/shared_widgets.dart';

// ============================================================================
// PANTALLA: LISTA
// ============================================================================
//
// Estructura: List<String>
//
// Operaciones implementadas:
//   add(x)        → Agregar elemento al final              O(1)
//   insert(i, x)  → Insertar en una posición específica    O(n)
//   removeAt(i)   → Eliminar por posición (índice)         O(n)
//   remove(x)     → Eliminar por valor                     O(n)
//   length        → Ver la cantidad de elementos           O(1)
//   sort()        → Ordenar alfabéticamente                O(n log n)
//   reversed      → Invertir el orden                      O(n)
// ============================================================================

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  static const Color _color = Colors.blue;

  // ✅ LISTA: estructura de datos principal
  final List<String> lista = [];

  String _resultado = 'Presiona una operación para ver el resultado aquí. lo que sea ';

  void _setResultado(String msg) => setState(() => _resultado = msg);

  String get _listaStr => 'lista = $lista';

  // ==========================================================================
  // OPERACIONES
  // ==========================================================================

  // 1. add(x) — Agregar al final
  void _add() {
    _pedirTexto('add(x)', 'Elemento a agregar', (x) {
      setState(() {
        lista.add(x);
        _resultado =
            'lista.add("$x")\n'
            '→ Elemento agregado al final de la lista.\n\n'
            '$_listaStr';
      });
    });
  }

  // 2. insert(i, x) — Insertar en posición
  void _insert() {
    _pedirTextoYPosicion('insert(i, x)', (x, i) {
      if (i < 0 || i > lista.length) {
        _setResultado(
            'Error: índice $i fuera de rango (0 - ${lista.length}).');
        return;
      }
      setState(() {
        lista.insert(i, x);
        _resultado =
            'lista.insert($i, "$x")\n'
            '→ Elemento "$x" insertado en la posición $i.\n\n'
            '$_listaStr';
      });
    });
  }

  // 3. removeAt(i) — Eliminar por posición
  void _removeAt() {
    if (lista.isEmpty) {
      _setResultado('La lista está vacía.');
      return;
    }
    _pedirPosicion('removeAt(i)', (i) {
      if (i < 0 || i >= lista.length) {
        _setResultado(
            'Error: índice $i fuera de rango (0 - ${lista.length - 1}).');
        return;
      }
      setState(() {
        final eliminado = lista.removeAt(i);
        _resultado =
            'lista.removeAt($i)\n'
            '→ Se eliminó "$eliminado" de la posición $i.\n\n'
            '$_listaStr';
      });
    });
  }

  // 4. remove(x) — Eliminar por valor
  void _remove() {
    if (lista.isEmpty) {
      _setResultado('La lista está vacía.');
      return;
    }
    _pedirTexto('remove(x)', 'Elemento a eliminar', (x) {
      setState(() {
        final encontrado = lista.contains(x);
        if (encontrado) {
          lista.remove(x);
          _resultado =
              'lista.remove("$x")\n'
              '→ Primera ocurrencia de "$x" eliminada. Retorna true.\n\n'
              '$_listaStr';
        } else {
          _resultado =
              'lista.remove("$x")\n'
              '→ "$x" no existe en la lista. Retorna false.';
        }
      });
    });
  }

  // 5. length — Ver longitud
  void _length() {
    _setResultado(
        'lista.length\n'
        '→ La lista tiene ${lista.length} elemento(s).');
  }

  // 6. sort() — Ordenar
  void _sort() {
    if (lista.isEmpty) {
      _setResultado('La lista está vacía.');
      return;
    }
    setState(() {
      lista.sort();
      _resultado =
          'lista.sort()\n'
          '→ Lista ordenada alfabéticamente.\n\n'
          '$_listaStr';
    });
  }

  // 7. reversed — Reversa
  void _reversed() {
    if (lista.isEmpty) {
      _setResultado('La lista está vacía.');
      return;
    }
    setState(() {
      final invertida = lista.reversed.toList();
      lista
        ..clear()
        ..addAll(invertida);
      _resultado =
          'lista.reversed\n'
          '→ Lista invertida.\n\n'
          '$_listaStr';
    });
  }

  // ==========================================================================
  // DIÁLOGOS
  // ==========================================================================

  void _pedirTexto(
      String titulo, String label, void Function(String) cb) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: InputDecoration(
              labelText: label, border: const OutlineInputBorder()),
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

  void _pedirPosicion(String titulo, void Function(int) cb) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
              labelText: 'Índice (i)', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              final i = int.tryParse(ctrl.text.trim());
              if (i != null) {
                Navigator.pop(context);
                cb(i);
              }
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _pedirTextoYPosicion(
      String titulo, void Function(String, int) cb) {
    final ctrlTexto = TextEditingController();
    final ctrlPos = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: ctrlTexto,
              autofocus: true,
              decoration: const InputDecoration(
                  labelText: 'Elemento (x)',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ctrlPos,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'Posición (i)',
                  border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              final i = int.tryParse(ctrlPos.text.trim());
              if (ctrlTexto.text.trim().isNotEmpty && i != null) {
                Navigator.pop(context);
                cb(ctrlTexto.text.trim(), i);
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
        title: const Text('Lista  —  List<String>'),
        backgroundColor: _color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Visualización de la lista
            _VisualizacionLista(lista: lista, color: _color),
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
                        metodo: 'add(x)',
                        descripcion: 'Agregar elemento al final',
                        color: _color,
                        onPressed: _add),
                    BotonOperacion(
                        metodo: 'insert(i, x)',
                        descripcion: 'Insertar en una posición específica',
                        color: _color,
                        onPressed: _insert),
                    BotonOperacion(
                        metodo: 'removeAt(i)',
                        descripcion: 'Eliminar por posición (índice)',
                        color: _color,
                        onPressed: _removeAt),
                    BotonOperacion(
                        metodo: 'remove(x)',
                        descripcion: 'Eliminar por valor',
                        color: _color,
                        onPressed: _remove),
                    BotonOperacion(
                        metodo: 'length',
                        descripcion: 'Ver la cantidad de elementos',
                        color: _color,
                        onPressed: _length),
                    BotonOperacion(
                        metodo: 'sort()',
                        descripcion: 'Ordenar elementos alfabéticamente',
                        color: _color,
                        onPressed: _sort),
                    BotonOperacion(
                        metodo: 'reversed',
                        descripcion: 'Invertir el orden de la lista',
                        color: _color,
                        onPressed: _reversed),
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
// Widget de visualización de la lista
// ============================================================================
class _VisualizacionLista extends StatelessWidget {
  final List<String> lista;
  final Color color;
  const _VisualizacionLista({required this.lista, required this.color});

  @override
  Widget build(BuildContext context) {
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
              Icon(Icons.list_alt, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                'Lista  (${lista.length} elementos)',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (lista.isEmpty)
            const Text('[ vacía ]', style: TextStyle(color: Colors.grey))
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: lista.asMap().entries.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Column(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: color,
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
                        const SizedBox(height: 2),
                        Text('[${e.key}]',
                            style: const TextStyle(
                                fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
