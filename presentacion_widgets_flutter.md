# Flutter Widgets — Tutorial del Taller
## Estructuras de Datos con Flutter
**Curso:** Estructura de Datos
**Tecnología:** Flutter 3 + Dart 3 + Material Design 3

---

## Slide 1 — ¿Qué es un Widget?

> En Flutter **todo es un Widget**.
> Un widget describe cómo se ve y cómo se comporta una parte de la interfaz.

```
App
└── MaterialApp
    └── Scaffold
        ├── AppBar
        └── Body
            ├── Column
            │   ├── Text
            │   ├── Row
            │   └── Container
```

- Los widgets se **anidan** para construir la UI.
- Existen dos tipos: **StatelessWidget** y **StatefulWidget**.

---

## Slide 2 — MaterialApp

> Raíz de toda aplicación Flutter. Configura el tema, rutas y título.

```dart
MaterialApp(
  title: 'Estructuras de Datos',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    colorSchemeSeed: const Color(0xFF1565C0),
    useMaterial3: true,
  ),
  home: const MenuScreen(),
)
```

| Propiedad | Descripción |
|---|---|
| `title` | Nombre de la app |
| `theme` | Tema visual global |
| `home` | Pantalla inicial |
| `debugShowCheckedModeBanner` | Oculta el banner "DEBUG" |

📌 **Usado en:** `main.dart`

---

## Slide 3 — StatelessWidget

> Widget **sin estado**. Su UI nunca cambia después de construirse.
> Ideal para pantallas que solo muestran información estática.

```dart
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ...
    );
  }
}
```

✅ Regla: si la pantalla **no necesita actualizarse**, usa `StatelessWidget`.

📌 **Usado en:** `menu_screen.dart`, `shared_widgets.dart`

---

## Slide 4 — StatefulWidget

> Widget **con estado**. Puede actualizarse cuando sus datos cambian.
> Se usa junto con `setState()` para reconstruir la UI.

```dart
class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final List<String> lista = []; // estado mutable

  void _add(String x) {
    setState(() {        // notifica a Flutter que debe redibujar
      lista.add(x);
    });
  }
}
```

| Método | Cuándo usarlo |
|---|---|
| `setState()` | Cuando cambia una variable que afecta la UI |
| `initState()` | Inicialización (se ejecuta una sola vez) |
| `dispose()` | Liberar recursos al destruir el widget |

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 5 — Scaffold

> Estructura base de una pantalla. Provee AppBar, body, FAB y más.

```dart
Scaffold(
  appBar: AppBar(
    title: const Text('Lista — List<String>'),
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
  ),
  body: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(/* ... */),
  ),
)
```

| Propiedad | Descripción |
|---|---|
| `appBar` | Barra superior |
| `body` | Contenido principal |
| `floatingActionButton` | Botón flotante |
| `bottomNavigationBar` | Barra inferior de navegación |

📌 **Usado en:** todas las pantallas

---

## Slide 6 — AppBar

> Barra superior de la pantalla. Muestra título, acciones y navegación.

```dart
AppBar(
  title: const Text('Pila — Stack (LIFO)'),
  backgroundColor: Colors.deepOrange,
  foregroundColor: Colors.white,  // color del texto e íconos
)
```

| Propiedad | Descripción |
|---|---|
| `title` | Widget del título |
| `backgroundColor` | Color de fondo |
| `foregroundColor` | Color de íconos y texto |
| `actions` | Lista de botones al lado derecho |
| `leading` | Botón al lado izquierdo (back arrow) |

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`, `menu_screen.dart`

---

## Slide 7 — Text

> Muestra texto en pantalla. Es el widget más básico de Flutter.

```dart
// Texto simple
const Text('Operaciones')

// Con estilo
Text(
  'lista.add("$x")',
  style: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    fontFamily: 'Courier New',
    color: Colors.blue,
  ),
)
```

| Propiedad de TextStyle | Descripción |
|---|---|
| `fontSize` | Tamaño en puntos lógicos |
| `fontWeight` | `bold`, `normal`, `w500`... |
| `color` | Color del texto |
| `fontFamily` | Tipografía (`Courier New`, etc.) |
| `decoration` | `lineThrough`, `underline`... |

📌 **Usado en:** todos los archivos

---

## Slide 8 — Column

> Organiza sus hijos en sentido **vertical** (de arriba a abajo).

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    Text('Operaciones'),
    SizedBox(height: 8),
    BotonOperacion(/* ... */),
    BotonOperacion(/* ... */),
    ResultadoBox(resultado: _resultado),
  ],
)
```

| Propiedad | Valores comunes |
|---|---|
| `mainAxisAlignment` | `start`, `center`, `spaceBetween`, `spaceAround` |
| `crossAxisAlignment` | `start`, `center`, `stretch`, `end` |
| `mainAxisSize` | `max` (ocupa todo), `min` (lo justo) |

📌 **Usado en:** todos los archivos

---

## Slide 9 — Row

> Organiza sus hijos en sentido **horizontal** (de izquierda a derecha).

```dart
Row(
  children: [
    Icon(Icons.list_alt, color: Colors.blue, size: 16),
    SizedBox(width: 6),
    Text(
      'Lista  (${lista.length} elementos)',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
  ],
)
```

| Propiedad | Valores comunes |
|---|---|
| `mainAxisAlignment` | `start`, `center`, `spaceBetween`, `end` |
| `crossAxisAlignment` | `start`, `center`, `end` |

> 💡 **Regla fácil:**
> - `Column` = vertical ↕
> - `Row` = horizontal ↔

📌 **Usado en:** todos los archivos

---

## Slide 10 — Container

> Caja multipropósito. Permite aplicar color, borde, tamaño, margen y padding.

```dart
Container(
  width: 44,
  height: 44,
  alignment: Alignment.center,
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: Colors.blue.withValues(alpha: 0.4)),
  ),
  child: Text(
    'A',
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
)
```

| Propiedad | Descripción |
|---|---|
| `width / height` | Dimensiones fijas |
| `color` | Color de fondo (sin `decoration`) |
| `decoration` | Estilos avanzados (borde, radio, gradiente) |
| `padding` | Espacio interno |
| `margin` | Espacio externo |
| `alignment` | Cómo posicionar el hijo |

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`, `shared_widgets.dart`

---

## Slide 11 — BoxDecoration

> Define el estilo visual de un `Container`: fondo, bordes y esquinas.

```dart
BoxDecoration(
  color: Colors.blue.withValues(alpha: 0.07), // fondo semitransparente
  borderRadius: BorderRadius.circular(12),    // esquinas redondeadas
  border: Border.all(
    color: Colors.blue.withValues(alpha: 0.3),
  ),
)
```

| Propiedad | Descripción |
|---|---|
| `color` | Color de fondo sólido |
| `borderRadius` | Redondear esquinas |
| `border` | Borde con color y grosor |
| `boxShadow` | Sombra |
| `gradient` | Degradado de colores |

> ⚠️ `Container` no puede tener `color` y `decoration` al mismo tiempo.

📌 **Usado en:** todos los archivos

---

## Slide 12 — Padding y SizedBox

> **Padding:** agrega espacio interno alrededor de su hijo.
> **SizedBox:** agrega espacio vacío fijo entre widgets.

```dart
// Padding — espacio alrededor de un widget
Padding(
  padding: const EdgeInsets.all(16),          // todos los lados
  // padding: const EdgeInsets.symmetric(      // horizontal / vertical
  //   horizontal: 12, vertical: 8),
  // padding: const EdgeInsets.only(bottom: 8), // un solo lado
  child: Column(/* ... */),
)

// SizedBox — separador entre widgets
Column(
  children: [
    Text('Título'),
    const SizedBox(height: 16),  // espacio vertical
    Text('Contenido'),
    const SizedBox(width: 8),    // espacio horizontal (dentro de Row)
  ],
)
```

📌 **Usado en:** todos los archivos

---

## Slide 13 — Expanded

> Hace que un hijo ocupe todo el espacio disponible dentro de `Row` o `Column`.

```dart
Column(
  children: [
    // Sección fija (no crece)
    _VisualizacionLista(lista: lista, color: Colors.blue),

    const SizedBox(height: 16),

    // Esta sección ocupa TODO el espacio restante
    Expanded(
      child: SingleChildScrollView(
        child: Column(/* operaciones + resultado */),
      ),
    ),
  ],
)
```

> 💡 Sin `Expanded`, Flutter lanzaría un error de overflow si el contenido
> es más grande que la pantalla.

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 14 — SingleChildScrollView

> Hace que su hijo sea **desplazable** (scrolleable) cuando el contenido
> no cabe en pantalla.

```dart
// Scroll vertical (por defecto)
SingleChildScrollView(
  child: Column(
    children: [
      BotonOperacion(/* ... */),
      BotonOperacion(/* ... */),
      // más botones...
      ResultadoBox(resultado: _resultado),
    ],
  ),
)

// Scroll horizontal
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: lista.map((e) => _CajaElemento(e)).toList(),
  ),
)
```

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 15 — ListView

> Lista desplazable de elementos. Más eficiente que `Column` + `SingleChildScrollView`
> cuando hay muchos elementos.

```dart
// ListView simple
ListView(
  padding: const EdgeInsets.all(24),
  children: [
    _TarjetaEstructura(titulo: 'Lista', /* ... */),
    const SizedBox(height: 16),
    _TarjetaEstructura(titulo: 'Pila', /* ... */),
    const SizedBox(height: 16),
    _TarjetaEstructura(titulo: 'Cola', /* ... */),
  ],
)

// ListView.builder — para listas dinámicas largas
ListView.builder(
  itemCount: lista.length,
  itemBuilder: (context, index) {
    return Text(lista[index]);
  },
)
```

| Tipo | Cuándo usarlo |
|---|---|
| `ListView` | Pocos elementos conocidos |
| `ListView.builder` | Listas dinámicas o largas |

📌 **Usado en:** `menu_screen.dart`

---

## Slide 16 — Icon

> Muestra un ícono del catálogo de Material Icons.

```dart
// Ícono simple
const Icon(Icons.list_alt)

// Con estilo
Icon(
  Icons.layers,
  color: Colors.deepOrange,
  size: 28,
)
```

> 💡 El catálogo completo está en:
> **fonts.google.com/icons**

Íconos usados en el taller:

| Ícono | Constante |
|---|---|
| 📋 Lista | `Icons.list_alt` |
| 📚 Capas | `Icons.layers` |
| 🚶 Cola | `Icons.queue` |
| ▶ Reproducir | `Icons.play_circle_outline` |
| 📤 Salida | `Icons.output` |

📌 **Usado en:** todos los archivos

---

## Slide 17 — Card e InkWell

> **Card:** superficie elevada con sombra y esquinas redondeadas.
> **InkWell:** agrega efecto de "toque" (ripple) a cualquier widget.

```dart
Card(
  elevation: 1,            // intensidad de la sombra
  child: InkWell(
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ListaScreen()),
    ),
    borderRadius: BorderRadius.circular(12),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(/* contenido de la tarjeta */),
    ),
  ),
)
```

> 💡 `InkWell` debe estar **dentro** de `Card` para que el ripple
> respete las esquinas redondeadas.

📌 **Usado en:** `menu_screen.dart`

---

## Slide 18 — Wrap y Chip

> **Wrap:** como `Row` pero los elementos saltan a la siguiente línea si no caben.
> **Chip:** etiqueta compacta, ideal para mostrar categorías o métodos.

```dart
Wrap(
  spacing: 6,       // espacio horizontal entre chips
  runSpacing: 4,    // espacio vertical entre filas
  children: ['add(x)', 'insert(i,x)', 'removeAt(i)']
      .map((op) => Chip(
            label: Text(
              op,
              style: const TextStyle(fontFamily: 'Courier New', fontSize: 11),
            ),
            backgroundColor: Colors.blue.withValues(alpha: 0.1),
            side: BorderSide(color: Colors.blue.withValues(alpha: 0.3)),
            visualDensity: VisualDensity.compact,
          ))
      .toList(),
)
```

📌 **Usado en:** `menu_screen.dart`

---

## Slide 19 — TextField

> Campo de entrada de texto. Permite al usuario escribir datos.

```dart
final ctrl = TextEditingController();

TextField(
  controller: ctrl,       // controlador para leer el valor
  autofocus: true,        // abre el teclado automáticamente
  keyboardType: TextInputType.number, // teclado numérico
  decoration: const InputDecoration(
    labelText: 'Elemento (x)',
    border: OutlineInputBorder(),  // borde rectangular
  ),
)

// Leer el valor ingresado
final valor = ctrl.text.trim();
```

| Propiedad | Descripción |
|---|---|
| `controller` | Accede al texto escrito |
| `autofocus` | Abre el teclado al aparecer |
| `keyboardType` | Tipo de teclado |
| `decoration` | Etiqueta, borde, hint, ícono |

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 20 — AlertDialog y showDialog

> Ventana modal que aparece sobre la pantalla para pedir información al usuario.

```dart
void _pedirTexto(void Function(String) cb) {
  final ctrl = TextEditingController();

  showDialog(           // muestra el diálogo
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('push(x)'),
      content: TextField(
        controller: ctrl,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'Elemento a apilar',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), // cerrar
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            if (ctrl.text.trim().isNotEmpty) {
              Navigator.pop(context);
              cb(ctrl.text.trim()); // devolver el valor
            }
          },
          child: const Text('Confirmar'),
        ),
      ],
    ),
  );
}
```

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 21 — TextButton y FilledButton

> Botones de Material Design 3 con diferentes niveles de énfasis visual.

```dart
// Bajo énfasis — acción secundaria (ej: Cancelar)
TextButton(
  onPressed: () => Navigator.pop(context),
  child: const Text('Cancelar'),
)

// Alto énfasis — acción principal (ej: Confirmar)
FilledButton(
  onPressed: () { /* acción */ },
  child: const Text('Confirmar'),
)

// Deshabilitar un botón
FilledButton(
  onPressed: null,  // null = deshabilitado
  child: const Text('No disponible'),
)
```

| Botón | Uso recomendado |
|---|---|
| `TextButton` | Acciones secundarias |
| `OutlinedButton` | Acciones medias |
| `FilledButton` | Acción principal de la pantalla |
| `FilledButton.tonal` | Acción secundaria importante |

📌 **Usado en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 22 — Navigator y MaterialPageRoute

> Maneja la navegación entre pantallas (push = ir, pop = regresar).

```dart
// Ir a otra pantalla
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const ListaScreen()),
)

// Regresar a la pantalla anterior
Navigator.pop(context)

// Regresar con un valor
Navigator.pop(context, 'resultado')
```

```
MenuScreen  ──push──►  ListaScreen
            ◄──pop───
```

| Método | Descripción |
|---|---|
| `push` | Ir a una nueva pantalla |
| `pop` | Regresar a la anterior |
| `pushReplacement` | Ir y reemplazar la actual |
| `pushAndRemoveUntil` | Ir y limpiar el historial |

📌 **Usado en:** `menu_screen.dart`, todos los diálogos

---

## Slide 23 — Widgets personalizados (Custom Widgets)

> Podemos crear nuestros propios widgets para **reutilizar** código.
> En el taller se crearon dos widgets reutilizables en `shared_widgets.dart`.

### BotonOperacion

```dart
BotonOperacion(
  metodo: 'add(x)',
  descripcion: 'Agregar elemento al final',
  color: Colors.blue,
  onPressed: _add,
)
```

### ResultadoBox

```dart
ResultadoBox(resultado: _resultado)
```

> 💡 Regla para extraer un widget:
> Si usas el mismo bloque de código **más de una vez**, conviértelo en widget.

📌 **Definidos en:** `shared_widgets.dart`
📌 **Usados en:** `lista_screen.dart`, `pila_screen.dart`, `cola_screen.dart`

---

## Slide 24 — Resumen: Árbol de Widgets del Taller

```
MiApp (MaterialApp)
└── MenuScreen (Scaffold)
    ├── AppBar
    └── ListView
        ├── Text
        └── Card × 3  (Lista / Pila / Cola)
            └── InkWell
                └── Padding
                    └── Column
                        ├── Row (ícono + título + flecha)
                        ├── Text (descripción)
                        └── Wrap
                            └── Chip × n  (operaciones)

ListaScreen / PilaScreen / ColaScreen (Scaffold)
├── AppBar
└── Padding
    └── Column
        ├── Container  ← visualización de la estructura
        │   └── SingleChildScrollView + Row/Column
        └── Expanded
            └── SingleChildScrollView
                └── Column
                    ├── BotonOperacion × n
                    └── ResultadoBox
                        └── showDialog → AlertDialog
                            ├── TextField
                            ├── TextButton
                            └── FilledButton
```

---

## Slide 25 — Cheatsheet de Widgets

| Widget | Para qué sirve |
|---|---|
| `MaterialApp` | Raíz de la app, tema global |
| `Scaffold` | Estructura base de una pantalla |
| `AppBar` | Barra superior |
| `StatelessWidget` | Pantalla sin estado |
| `StatefulWidget` | Pantalla con estado mutable |
| `Text` | Mostrar texto |
| `Column` | Layout vertical ↕ |
| `Row` | Layout horizontal ↔ |
| `Container` | Caja con estilo (color, borde, tamaño) |
| `BoxDecoration` | Estilos de `Container` |
| `Padding` | Espacio interno |
| `SizedBox` | Espacio vacío fijo |
| `Expanded` | Ocupa el espacio disponible |
| `SingleChildScrollView` | Scroll para contenido largo |
| `ListView` | Lista desplazable |
| `Icon` | Ícono de Material Icons |
| `Card` | Superficie elevada con sombra |
| `InkWell` | Efecto ripple al tocar |
| `Wrap` | Row que hace salto de línea |
| `Chip` | Etiqueta compacta |
| `TextField` | Entrada de texto |
| `AlertDialog` | Ventana modal |
| `TextButton` | Botón sin relleno |
| `FilledButton` | Botón con relleno (énfasis alto) |
| `Navigator.push` | Navegar a otra pantalla |
| `Navigator.pop` | Regresar a la pantalla anterior |

---

*Generado para el curso de Estructura de Datos — Flutter 3.27.1 + Dart 3.6.0*
