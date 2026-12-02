import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/layout/responsive_page.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/features/lab/domain/curve_spec.dart';
import 'package:dayronxd/features/lab/presentation/graph_view.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';

enum ExplorerMode {
  linear('Lineal'),
  quadratic('Cuadrática'),
  transform('Transformaciones');

  const ExplorerMode(this.label);
  final String label;
}

/// Explorador matemático: grafica funciones lineales, cuadráticas y sus
/// transformaciones, y actualiza la gráfica y la ecuación mientras mueves los deslizadores.
class ExplorerScreen extends StatefulWidget {
  const ExplorerScreen({super.key});

  @override
  State<ExplorerScreen> createState() => _ExplorerScreenState();
}

class _ExplorerScreenState extends State<ExplorerScreen> {
  static const _zoomLevels = [5.0, 10.0, 20.0];

  ExplorerMode _mode = ExplorerMode.linear;

  // Lineal: y = m x + n
  double _m = 1;
  double _n = 0;

  // Cuadrática: y = a (x − h)² + k
  double _qa = 1;
  double _qh = 0;
  double _qk = 0;

  // Transformaciones: y = a f( b (x − c) ) + d
  BaseFunction _base = BaseFunction.quadratic;
  double _ta = 1;
  double _tb = 1;
  double _tc = 0;
  double _td = 0;
  bool _showBase = true;

  double _half = 10;

  CurveSpec get _spec => switch (_mode) {
        ExplorerMode.linear => CurveSpec.linear(_m, _n),
        ExplorerMode.quadratic => CurveSpec.vertex(_qa, _qh, _qk),
        ExplorerMode.transform =>
          CurveSpec(base: _base, a: _ta, b: _tb, c: _tc, d: _td),
      };

  List<GraphPoint> _points(CurveSpec spec) {
    String pair(double x, double y) => '(${formatNumber(x)}, ${formatNumber(y)})';
    final roots = [for (final r in spec.realRoots) GraphPoint(r, 0, label: pair(r, 0))];
    return switch (_mode) {
      ExplorerMode.linear => [GraphPoint(0, _n, label: pair(0, _n)), ...roots],
      ExplorerMode.quadratic => [GraphPoint(_qh, _qk, label: 'V${pair(_qh, _qk)}'), ...roots],
      ExplorerMode.transform => const [],
    };
  }

  List<String> _info(CurveSpec spec) {
    switch (_mode) {
      case ExplorerMode.linear:
        final lines = <String>['Pendiente m = ${formatNumber(_m)}', 'Corte con el eje y: (0, ${formatNumber(_n)})'];
        if (_m == 0) {
          lines.add(_n == 0 ? 'La recta coincide con el eje x' : 'Recta horizontal: no corta el eje x');
        } else {
          lines.add('Corte con el eje x: (${formatNumber(spec.realRoots.first)}, 0)');
        }
        lines.add(_m > 0 ? 'Función creciente' : (_m < 0 ? 'Función decreciente' : 'Función constante'));
        return lines;
      case ExplorerMode.quadratic:
        if (_qa == 0) {
          return ['Con a = 0 la parábola se convierte en la recta horizontal y = ${formatNumber(_qk)}'];
        }
        final roots = spec.realRoots;
        return [
          'Forma general: ${standardForm(_qa, _qh, _qk)}',
          'Vértice: (${formatNumber(_qh)}, ${formatNumber(_qk)})',
          'Eje de simetría: x = ${formatNumber(_qh)}',
          _qa > 0 ? 'Abre hacia arriba (mínimo en el vértice)' : 'Abre hacia abajo (máximo en el vértice)',
          roots.isEmpty
              ? 'No corta el eje x'
              : 'Cortes con el eje x: ${roots.map((r) => formatNumber(r)).join(' y ')}',
        ];
      case ExplorerMode.transform:
        return [
          'a: estiramiento vertical (si es negativo, reflexión en el eje x)',
          'b: estiramiento horizontal de factor 1/b (si es negativo, reflexión en el eje y)',
          'c: desplazamiento horizontal  ·  d: desplazamiento vertical',
        ];
    }
  }

  String get _hint => switch (_mode) {
        ExplorerMode.linear => 'La pendiente m indica cuánto sube y cuando x avanza una unidad. Mueve n: ¿qué cambia?',
        ExplorerMode.quadratic => 'El vértice (h, k) es el punto más alto o más bajo. ¿Qué pasa cuando a cambia de signo?',
        ExplorerMode.transform => 'Prueba c y d: ¿desplazan la gráfica en horizontal o en vertical? Observa el signo de c.',
      };

  void _resetParams() {
    setState(() {
      switch (_mode) {
        case ExplorerMode.linear:
          _m = 1;
          _n = 0;
        case ExplorerMode.quadratic:
          _qa = 1;
          _qh = 0;
          _qk = 0;
        case ExplorerMode.transform:
          _ta = 1;
          _tb = 1;
          _tc = 0;
          _td = 0;
      }
    });
  }

  void _zoom(int direction) {
    final index = _zoomLevels.indexOf(_half);
    final next = (index + direction).clamp(0, _zoomLevels.length - 1).toInt();
    setState(() => _half = _zoomLevels[next]);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final spec = _spec;

    final graph = GraphView(
      curves: (_mode == ExplorerMode.transform && _showBase)
          ? [CurveSpec(base: _base), spec]
          : [spec],
      colors: (_mode == ExplorerMode.transform && _showBase)
          ? const [Brand.silverDim, AppColors.primary]
          : const [AppColors.primary],
      halfRange: _half,
      points: _points(spec),
    );

    return ResponsivePage(
      maxWidth: 1180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('LABORATORIO', style: AppText.label),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text('Explorador de funciones', style: AppText.display(34)),
          ),
          const SizedBox(height: 6),
          const Text(
            'Mueve los parámetros y observa cómo cambia la gráfica en tiempo real.',
            style: AppText.muted,
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final mode in ExplorerMode.values)
                ChoiceChip(
                  label: Text(mode.label),
                  selected: _mode == mode,
                  onSelected: (_) => setState(() => _mode = mode),
                ),
            ],
          ),
          const SizedBox(height: 22),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: graph),
                const SizedBox(width: 28),
                Expanded(flex: 2, child: _controls(spec)),
              ],
            )
          else ...[
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: graph,
              ),
            ),
            const SizedBox(height: 20),
            _controls(spec),
          ],
        ],
      ),
    );
  }

  Widget _controls(CurveSpec spec) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(0, 4, 0, 14),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Brand.hairline)),
          ),
          child: Semantics(
            label: 'Ecuación: ${spec.equation}',
            child: ExcludeSemantics(
              child: Text(spec.equation, style: AppText.math(30, color: AppColors.primary)),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ..._sliders(),
        const SizedBox(height: 6),
        Row(
          children: [
            const Text('Escala', style: AppText.muted),
            IconButton(
              tooltip: 'Acercar',
              onPressed: _half <= _zoomLevels.first ? null : () => _zoom(-1),
              icon: const Icon(Icons.zoom_in),
            ),
            Text('±${formatNumber(_half)}', style: const TextStyle(fontWeight: FontWeight.w600)),
            IconButton(
              tooltip: 'Alejar',
              onPressed: _half >= _zoomLevels.last ? null : () => _zoom(1),
              icon: const Icon(Icons.zoom_out),
            ),
            const Spacer(),
            SparkButton(
              label: 'Restablecer',
              icon: Icons.restart_alt,
              variant: SparkButtonVariant.secondary,
              expand: false,
              onPressed: _resetParams,
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (final line in _info(spec))
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 7, right: 10),
                  child: Icon(Icons.circle, size: 5, color: AppColors.primary),
                ),
                Expanded(child: Text(line, style: AppText.muted)),
              ],
            ),
          ),
        const SizedBox(height: 14),
        MascotBubble(message: _hint, mood: MascotMood.hint, size: 76),
      ],
    );
  }

  List<Widget> _sliders() {
    switch (_mode) {
      case ExplorerMode.linear:
        return [
          _ParamSlider(name: 'm', value: _m, min: -5, max: 5, divisions: 100, onChanged: (v) => setState(() => _m = v)),
          _ParamSlider(name: 'n', value: _n, min: -10, max: 10, divisions: 40, onChanged: (v) => setState(() => _n = v)),
        ];
      case ExplorerMode.quadratic:
        return [
          _ParamSlider(name: 'a', value: _qa, min: -4, max: 4, divisions: 80, onChanged: (v) => setState(() => _qa = v)),
          _ParamSlider(name: 'h', value: _qh, min: -8, max: 8, divisions: 32, onChanged: (v) => setState(() => _qh = v)),
          _ParamSlider(name: 'k', value: _qk, min: -8, max: 8, divisions: 32, onChanged: (v) => setState(() => _qk = v)),
        ];
      case ExplorerMode.transform:
        return [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final base in BaseFunction.values)
                ChoiceChip(
                  label: Text('f(x) = ${base.symbol}'),
                  selected: _base == base,
                  onSelected: (_) => setState(() => _base = base),
                ),
            ],
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mostrar la función original f(x)', style: AppText.muted),
            value: _showBase,
            onChanged: (v) => setState(() => _showBase = v),
          ),
          _ParamSlider(name: 'a', value: _ta, min: -4, max: 4, divisions: 80, onChanged: (v) => setState(() => _ta = v)),
          _ParamSlider(
            name: 'b',
            value: _tb,
            min: -4,
            max: 4,
            divisions: 80,
            // b = 0 aplastaría la gráfica en una recta: se evita.
            onChanged: (v) => setState(() => _tb = v.abs() < 0.05 ? 0.1 : v),
          ),
          _ParamSlider(name: 'c', value: _tc, min: -8, max: 8, divisions: 32, onChanged: (v) => setState(() => _tc = v)),
          _ParamSlider(name: 'd', value: _td, min: -8, max: 8, divisions: 32, onChanged: (v) => setState(() => _td = v)),
        ];
    }
  }
}

class _ParamSlider extends StatelessWidget {
  const _ParamSlider({
    required this.name,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String name;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(name, style: AppText.math(20, color: AppColors.primary)),
            Text(' = ${formatNumber(value)}', style: AppText.math(20)),
          ],
        ),
        Slider(
          value: value.clamp(min, max).toDouble(),
          min: min,
          max: max,
          divisions: divisions,
          label: formatNumber(value),
          semanticFormatterCallback: (v) => '$name igual a ${formatNumber(v)}',
          onChanged: onChanged,
        ),
      ],
    );
  }
}
