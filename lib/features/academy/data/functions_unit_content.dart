import 'package:dayronxd/features/academy/domain/lesson.dart';
import 'package:dayronxd/features/lab/domain/curve_spec.dart';

/// IB Matemáticas: Análisis y Enfoques. Unidad 1: Funciones.
const MathUnit functionsUnit = MathUnit(
  id: 'u1',
  number: 1,
  title: 'Funciones',
  subtitle: 'Matemáticas: Análisis y Enfoques',
  lessons: [
    // ------------------------------------------------------------ 1
    Lesson(
      id: 'u1-l1',
      number: 1,
      title: 'Concepto de función',
      subtitle: 'Una entrada, una sola salida',
      minutes: 8,
      objectives: [
        'Distinguir una relación de una función.',
        'Identificar entradas, salidas, dominio y recorrido.',
        'Aplicar el criterio de la recta vertical.',
      ],
      blocks: [
        HeadingBlock('¿Qué es una función?'),
        ParagraphBlock(
          'Una relación asocia valores de un conjunto, las entradas (x), con valores de otro, las salidas (y). '
          'Una función es una relación con una regla estricta: a cada entrada le corresponde exactamente una salida.',
        ),
        FormulaBlock(
          'f: x ↦ f(x)',
          caption: 'A cada x del dominio le corresponde un único valor f(x).',
        ),
        ParagraphBlock(
          'El dominio es el conjunto de entradas permitidas. El recorrido (o rango) es el conjunto de salidas que '
          'realmente se obtienen.',
        ),
        ExampleBlock(
          title: 'Ejemplo 1: pares ordenados',
          problem: '¿Es función la relación {(1, 4), (2, 5), (3, 4)}?',
          steps: [
            'Las entradas son 1, 2 y 3, y cada una aparece una sola vez.',
            'Por tanto, cada entrada tiene una única salida.',
            'Que 1 y 3 compartan la salida 4 no es un problema.',
          ],
          result: 'Sí es una función. Dominio {1, 2, 3}; recorrido {4, 5}.',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: una ecuación',
          problem: '¿Define x = y² a y como función de x?',
          steps: [
            'Tomamos x = 9.',
            'y² = 9 se cumple para y = 3 y también para y = −3.',
            'Una misma entrada tiene dos salidas.',
          ],
          result: 'No es una función de x.',
        ),
        HeadingBlock('Criterio de la recta vertical'),
        ParagraphBlock(
          'Una curva es la gráfica de una función de x si toda recta vertical la corta, como máximo, en un punto. '
          'Si alguna recta vertical la corta dos veces, esa x tiene dos salidas.',
        ),
        GraphBlock(
          curves: [CurveSpec.vertex(1, 0, 0)],
          caption: 'y = x² sí es función: cada recta vertical la corta una sola vez.',
        ),
        GraphBlock(
          curves: [
            CurveSpec(base: BaseFunction.squareRoot),
            CurveSpec(base: BaseFunction.squareRoot, a: -1),
          ],
          points: [GraphPoint(4, 2, label: '(4, 2)'), GraphPoint(4, -2, label: '(4, −2)')],
          caption: 'x = y² no es función de x: la recta x = 4 la corta en (4, 2) y en (4, −2).',
        ),
        PitfallBlock(
          'Confundir "dos entradas con la misma salida" (permitido, como f(2) = f(−2) en f(x) = x²) con '
          '"una entrada con dos salidas" (prohibido).',
        ),
        PitfallBlock(
          'Creer que toda ecuación con x e y define una función de x. Hay que comprobar que cada x produzca un único y.',
        ),
      ],
      summary: [
        'Función: a cada entrada, exactamente una salida.',
        'Dominio: entradas permitidas. Recorrido: salidas obtenidas.',
        'Criterio de la recta vertical para reconocer gráficas de funciones.',
      ],
    ),

    // ------------------------------------------------------------ 2
    Lesson(
      id: 'u1-l2',
      number: 2,
      title: 'Notación funcional',
      subtitle: 'Leer, escribir y evaluar f(x)',
      minutes: 8,
      objectives: [
        'Leer y escribir f(x) y f: x ↦ …',
        'Evaluar funciones para valores numéricos y expresiones.',
        'Resolver ecuaciones de la forma f(x) = k.',
      ],
      blocks: [
        HeadingBlock('Dar nombre a una función'),
        ParagraphBlock(
          'La notación f(x) da nombre a la función (f) y muestra su variable de entrada (x). '
          'f(4) se lee "f de 4" y significa la salida que produce la función cuando la entrada es 4.',
        ),
        FormulaBlock('f(x) = 3x − 2', caption: 'Notación funcional.'),
        FormulaBlock('f: x ↦ 3x − 2', caption: 'Notación de correspondencia: la misma función.'),
        ParagraphBlock(
          'El nombre de la variable no cambia la función: f(t) = 3t − 2 es la misma función. '
          'También se usan otras letras, como g o h, para distinguir funciones.',
        ),
        ExampleBlock(
          title: 'Ejemplo 1: evaluar',
          problem: 'Sea f(x) = 3x − 2. Calcula f(4) y f(−1).',
          steps: [
            'f(4) = 3(4) − 2 = 12 − 2 = 10.',
            'f(−1) = 3(−1) − 2 = −3 − 2 = −5.',
          ],
          result: 'f(4) = 10 y f(−1) = −5.',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: evaluar con una expresión',
          problem: 'Sea f(x) = 2x + 1. Halla f(a + 1).',
          steps: [
            'Reemplazamos x por (a + 1), conservando el paréntesis.',
            'f(a + 1) = 2(a + 1) + 1 = 2a + 2 + 1.',
          ],
          result: 'f(a + 1) = 2a + 3.',
        ),
        ExampleBlock(
          title: 'Ejemplo 3: resolver f(x) = k',
          problem: 'Sea f(x) = 3x − 2. ¿Para qué x se cumple f(x) = 10?',
          steps: [
            'Planteamos 3x − 2 = 10.',
            'Sumamos 2: 3x = 12.',
            'Dividimos entre 3: x = 4.',
          ],
          result: 'x = 4 (coincide con f(4) = 10).',
        ),
        PitfallBlock(
          'f(x) no significa "f multiplicado por x". Es el valor de la función en x.',
        ),
        PitfallBlock(
          'f(a + b) no es, en general, f(a) + f(b). Con f(x) = x²: f(1 + 2) = 9, pero f(1) + f(2) = 1 + 4 = 5.',
        ),
        PitfallBlock(
          'Al sustituir valores negativos, usa paréntesis: en x² − 5x con x = −1 queda (−1)² − 5(−1) = 1 + 5.',
        ),
      ],
      summary: [
        'f(a) es la salida cuando la entrada es a.',
        'Sustituye siempre con paréntesis y respeta los signos.',
        'f(x) = k se resuelve como una ecuación en x.',
      ],
    ),

    // ------------------------------------------------------------ 3
    Lesson(
      id: 'u1-l3',
      number: 3,
      title: 'Dominio y recorrido',
      subtitle: 'Qué entra y qué sale',
      minutes: 10,
      objectives: [
        'Determinar el dominio detectando restricciones.',
        'Determinar el recorrido de funciones sencillas.',
        'Usar desigualdades e intervalos para describirlos.',
      ],
      blocks: [
        HeadingBlock('Dominio y recorrido'),
        ParagraphBlock(
          'El dominio es el conjunto de valores de x para los que la función está definida. '
          'El recorrido es el conjunto de valores de y que la función toma.',
        ),
        FormulaBlock('x ≥ 3   ⇔   x ∈ [3, ∞)', caption: 'El corchete incluye el extremo; el paréntesis no.'),
        ParagraphBlock('Dos restricciones aparecen constantemente al buscar el dominio:'),
        BulletsBlock([
          'No se puede dividir entre 0: el denominador debe ser distinto de 0.',
          'No existe la raíz cuadrada real de un número negativo: el radicando debe ser mayor o igual que 0.',
        ]),
        ExampleBlock(
          title: 'Ejemplo 1: una raíz',
          problem: 'Halla el dominio de f(x) = √(x − 3).',
          steps: [
            'El radicando debe cumplir x − 3 ≥ 0.',
            'Despejamos: x ≥ 3.',
          ],
          result: 'Dominio: x ≥ 3. El 3 sí pertenece porque √0 = 0.',
        ),
        GraphBlock(
          curves: [CurveSpec(base: BaseFunction.squareRoot, c: 3)],
          halfRange: 8,
          caption: 'y = √(x − 3) empieza en x = 3 y solo existe a su derecha.',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: una fracción',
          problem: 'Halla el dominio de f(x) = 1/(x + 2).',
          steps: [
            'El denominador no puede ser 0: x + 2 ≠ 0.',
            'Despejamos: x ≠ −2.',
          ],
          result: 'Dominio: x ∈ ℝ, x ≠ −2.',
        ),
        ExampleBlock(
          title: 'Ejemplo 3: el recorrido de una parábola',
          problem: 'Halla el recorrido de f(x) = x² + 1.',
          steps: [
            'x² ≥ 0 para todo x, y x² = 0 solo cuando x = 0.',
            'Sumar 1 desplaza todos los valores hacia arriba: el menor valor es 1.',
          ],
          result: 'Recorrido: y ≥ 1.',
        ),
        GraphBlock(
          curves: [CurveSpec.vertex(1, 0, 1)],
          points: [GraphPoint(0, 1, label: '(0, 1)')],
          caption: 'La gráfica de y = x² + 1 nunca baja de y = 1.',
        ),
        ExampleBlock(
          title: 'Ejemplo 4: dominio restringido',
          problem: 'Sea f(x) = 2x + 1 con dominio 0 ≤ x ≤ 3. Halla su recorrido.',
          steps: [
            'La función es creciente, así que el menor valor está en x = 0 y el mayor en x = 3.',
            'f(0) = 1 y f(3) = 7.',
          ],
          result: 'Recorrido: 1 ≤ y ≤ 7.',
        ),
        PitfallBlock('Confundir dominio (valores de x) con recorrido (valores de y).'),
        PitfallBlock('Excluir el extremo en una raíz: el radicando puede valer 0, por eso la desigualdad es ≥ y no >.'),
        PitfallBlock('Olvidar que, al restringir el dominio, el recorrido también puede cambiar.'),
      ],
      summary: [
        'Dominio: x permitidos. Busca divisiones entre 0 y raíces de negativos.',
        'Recorrido: y obtenidos. Apóyate en la gráfica o en el mínimo y máximo.',
        'Intervalos: [ ] incluye el extremo, ( ) no.',
      ],
    ),

    // ------------------------------------------------------------ 4
    Lesson(
      id: 'u1-l4',
      number: 4,
      title: 'Funciones lineales',
      subtitle: 'Pendiente, ordenada y ecuaciones de rectas',
      minutes: 10,
      objectives: [
        'Hallar la pendiente de una recta y escribir su ecuación.',
        'Calcular los cortes con los ejes.',
        'Reconocer rectas paralelas y perpendiculares.',
      ],
      blocks: [
        HeadingBlock('La recta y = mx + c'),
        ParagraphBlock(
          'Una función lineal tiene gráfica recta. En y = mx + c, m es la pendiente (cuánto cambia y por cada unidad que '
          'avanza x) y c es la ordenada en el origen (el valor de y cuando x = 0).',
        ),
        FormulaBlock('y = mx + c', caption: 'Forma pendiente–ordenada.'),
        FormulaBlock('m = (y₂ − y₁) / (x₂ − x₁)', caption: 'Pendiente por dos puntos.'),
        FormulaBlock('y − y₁ = m(x − x₁)', caption: 'Recta por un punto con pendiente conocida.'),
        FormulaBlock('ax + by + d = 0', caption: 'Forma general.'),
        FormulaBlock('m₁ = m₂ (paralelas)      m₁ · m₂ = −1 (perpendiculares)'),
        ExampleBlock(
          title: 'Ejemplo 1: recta por dos puntos',
          problem: 'Halla la ecuación de la recta que pasa por (1, 2) y (4, 11).',
          steps: [
            'm = (11 − 2)/(4 − 1) = 9/3 = 3.',
            'Con el punto (1, 2): y − 2 = 3(x − 1).',
            'Desarrollamos: y = 3x − 3 + 2 = 3x − 1.',
          ],
          result: 'y = 3x − 1 (comprobación: en x = 4, y = 11).',
        ),
        GraphBlock(
          curves: [CurveSpec.linear(2, -3)],
          points: [GraphPoint(0, -3, label: '(0, −3)'), GraphPoint(1.5, 0, label: '(1,5; 0)')],
          caption: 'y = 2x − 3: pendiente 2, corte con el eje y en −3, corte con el eje x en 1,5.',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: cortes con los ejes',
          problem: 'Halla los cortes de y = 2x − 6 con los ejes.',
          steps: [
            'Eje y: x = 0 → y = −6.',
            'Eje x: y = 0 → 2x − 6 = 0 → x = 3.',
          ],
          result: 'Cortes en (0, −6) y (3, 0).',
        ),
        ExampleBlock(
          title: 'Ejemplo 3: paralela y perpendicular',
          problem: 'La recta r es y = 3x − 1. Halla la paralela a r por (0, 5) y la pendiente de una perpendicular.',
          steps: [
            'Paralela: misma pendiente, m = 3. Pasa por (0, 5), luego c = 5.',
            'Perpendicular: 3 · m = −1 → m = −1/3.',
          ],
          result: 'Paralela: y = 3x + 5. Pendiente perpendicular: −1/3.',
        ),
        PitfallBlock('Restar en orden distinto arriba y abajo: si usas y₂ − y₁ arriba, usa x₂ − x₁ abajo.'),
        PitfallBlock('Perpendicular no es solo "cambiar el signo": hay que invertir y cambiar el signo (2 → −1/2).'),
        PitfallBlock('Una recta vertical (x = k) no tiene pendiente definida y no es la gráfica de una función.'),
      ],
      summary: [
        'm mide la inclinación; c es el corte con el eje y.',
        'Paralelas: misma m. Perpendiculares: m₁ · m₂ = −1.',
        'Corte con el eje x: resuelve y = 0.',
      ],
    ),

    // ------------------------------------------------------------ 5
    Lesson(
      id: 'u1-l5',
      number: 5,
      title: 'Transformaciones de funciones',
      subtitle: 'Mover, estirar y reflejar gráficas',
      minutes: 12,
      objectives: [
        'Identificar traslaciones, estiramientos y reflexiones.',
        'Aplicar y = a f(b(x − c)) + d a una gráfica o a un punto.',
        'Predecir cómo cambia una gráfica antes de dibujarla.',
      ],
      blocks: [
        HeadingBlock('Cómo cambia la gráfica'),
        ParagraphBlock('Partimos de la gráfica de y = f(x). Cada modificación de la ecuación produce un efecto concreto:'),
        BulletsBlock([
          'y = f(x) + d: traslación vertical de d unidades (vector (0, d)).',
          'y = f(x − c): traslación horizontal de c unidades (vector (c, 0)).',
          'y = a f(x): estiramiento vertical de factor a. Si a < 0 también refleja en el eje x.',
          'y = f(bx): estiramiento horizontal de factor 1/b. Si b < 0 también refleja en el eje y.',
          'y = −f(x): reflexión en el eje x.   y = f(−x): reflexión en el eje y.',
        ]),
        FormulaBlock(
          'y = a f( b(x − c) ) + d',
          caption: 'Transformación general. Un punto (x, y) de f pasa a (x/b + c, a·y + d).',
        ),
        ParagraphBlock(
          'Orden recomendado para un punto: primero estiramientos y reflexiones (con a y b), después las traslaciones (con c y d).',
        ),
        ExampleBlock(
          title: 'Ejemplo 1: la parábola base',
          problem: 'Describe cómo se obtiene y = 2(x − 3)² + 1 a partir de y = x².',
          steps: [
            'a = 2: estiramiento vertical de factor 2 (la parábola es más estrecha).',
            'c = 3: traslación de 3 unidades a la derecha.',
            'd = 1: traslación de 1 unidad hacia arriba.',
            'El vértice (0, 0) pasa a (3, 1).',
          ],
          result: 'Vértice (3, 1); se abre hacia arriba. Comprobación: (1, 1) pasa a (4, 3) y 2(4 − 3)² + 1 = 3.',
        ),
        GraphBlock(
          curves: [CurveSpec.vertex(1, 0, 0), CurveSpec.vertex(2, 3, 1)],
          points: [GraphPoint(3, 1, label: 'V(3, 1)')],
          halfRange: 8,
          caption: 'En azul, y = x². En blanco, y = 2(x − 3)² + 1.',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: transformar un punto',
          problem: 'El punto (4, −2) está en y = f(x). ¿Dónde queda en y = 3f(x) + 1?',
          steps: [
            'La x no cambia: sigue siendo 4.',
            'La nueva y es 3 · (−2) + 1 = −6 + 1 = −5.',
          ],
          result: 'El punto pasa a (4, −5).',
        ),
        ExampleBlock(
          title: 'Ejemplo 3: estiramiento horizontal',
          problem: 'El punto (6, 8) está en y = f(x). ¿Dónde queda en y = f(2x)?',
          steps: [
            'Factor horizontal 1/b = 1/2: la coordenada x se reduce a la mitad.',
            'La coordenada y no cambia.',
          ],
          result: 'El punto pasa a (3, 8).',
        ),
        PitfallBlock('f(x − 3) desplaza 3 unidades a la derecha, no a la izquierda: el signo "−" engaña.'),
        PitfallBlock('En y = f(bx) el factor horizontal es 1/b, no b. Con b = 2 la gráfica se comprime.'),
        PitfallBlock('Aplicar primero la traslación y después el estiramiento cambia el resultado: respeta el orden.'),
      ],
      summary: [
        'Cambios en x (dentro del paréntesis) actúan "al revés": c desplaza hacia +x, b estira por 1/b.',
        'Cambios en y (fuera) actúan directamente: a estira, d desplaza.',
        'Punto (x, y) → (x/b + c, a·y + d).',
      ],
    ),

    // ------------------------------------------------------------ 6
    Lesson(
      id: 'u1-l6',
      number: 6,
      title: 'Interpretación gráfica',
      subtitle: 'Leer información en una gráfica',
      minutes: 10,
      objectives: [
        'Leer cortes, dominio, recorrido, extremos y crecimiento.',
        'Resolver f(x) = g(x) mediante una intersección.',
        'Interpretar pendiente y ordenada en un contexto.',
      ],
      blocks: [
        HeadingBlock('Qué se puede leer en una gráfica'),
        BulletsBlock([
          'Corte con el eje y: el punto con x = 0. Cortes con el eje x (ceros o raíces): puntos con y = 0.',
          'Creciente: al aumentar x, aumenta y. Decreciente: al aumentar x, disminuye y.',
          'Máximo o mínimo: el valor más alto o más bajo de y (se lee en la coordenada y).',
          'Dominio: valores de x cubiertos por la gráfica. Recorrido: valores de y cubiertos.',
        ]),
        GraphBlock(
          curves: [CurveSpec.vertex(1, 1, -4)],
          points: [
            GraphPoint(-1, 0, label: '(−1, 0)'),
            GraphPoint(3, 0, label: '(3, 0)'),
            GraphPoint(1, -4, label: '(1, −4)'),
            GraphPoint(0, -3, label: '(0, −3)'),
          ],
          caption: 'y = (x − 1)² − 4.',
        ),
        ExampleBlock(
          title: 'Ejemplo 1: leer la gráfica de y = (x − 1)² − 4',
          problem: 'Describe sus características.',
          steps: [
            'Corte con el eje y: (0, −3). Cortes con el eje x: (−1, 0) y (3, 0).',
            'Vértice (1, −4): es un mínimo, y vale −4.',
            'Decreciente para x < 1 y creciente para x > 1.',
            'Dominio: x ∈ ℝ. Recorrido: y ≥ −4.',
          ],
          result: 'Mínimo −4 en x = 1; ceros en x = −1 y x = 3.',
        ),
        HeadingBlock('Intersección de dos gráficas'),
        ParagraphBlock(
          'Donde se cruzan las gráficas de f y g, ambas tienen la misma y: ahí se cumple f(x) = g(x). '
          'La solución de la ecuación es la coordenada x del punto de cruce.',
        ),
        GraphBlock(
          curves: [CurveSpec.linear(1, 1), CurveSpec.linear(-1, 5)],
          points: [GraphPoint(2, 3, label: '(2, 3)')],
          caption: 'y = x + 1 e y = −x + 5 se cruzan en (2, 3).',
        ),
        ExampleBlock(
          title: 'Ejemplo 2: resolver f(x) = g(x)',
          problem: 'Resuelve x + 1 = −x + 5.',
          steps: [
            'Agrupamos: 2x = 4.',
            'x = 2. Comprobación: f(2) = 3 y g(2) = 3.',
          ],
          result: 'x = 2 (el punto de cruce es (2, 3)).',
        ),
        ExampleBlock(
          title: 'Ejemplo 3: interpretar en un contexto',
          problem: 'El costo de alquilar una bicicleta es C = 5t + 20, con t en horas y C en euros. ¿Qué significan 5 y 20?',
          steps: [
            'La pendiente 5 indica cuánto aumenta C por cada hora: 5 euros por hora.',
            'La ordenada 20 es el valor en t = 0: un cargo fijo de 20 euros.',
          ],
          result: 'Tarifa de 5 euros por hora más 20 euros fijos.',
        ),
        PitfallBlock('Leer la x donde se pide la y: el máximo o el mínimo es una coordenada y.'),
        PitfallBlock('En f(x) = g(x), la solución es la x del cruce, no la y.'),
        PitfallBlock('Dar la pendiente sin unidades en un contexto: indica siempre "unidad de y por unidad de x".'),
      ],
      summary: [
        'Cortes: eje y con x = 0; eje x con y = 0.',
        'Extremos se leen en y; el crecimiento, de izquierda a derecha.',
        'f(x) = g(x) se resuelve en la x del punto de intersección.',
      ],
    ),
  ],
);
