import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/features/academy/domain/lesson.dart';
import 'package:dayronxd/features/lab/presentation/graph_view.dart';

/// Dibuja un bloque de lección con su propio estilo editorial.
class LessonBlockView extends StatelessWidget {
  const LessonBlockView(this.block, {super.key});

  final LessonBlock block;

  @override
  Widget build(BuildContext context) {
    return switch (block) {
      HeadingBlock b => Padding(
          padding: const EdgeInsets.only(top: 30, bottom: 10),
          child: Semantics(header: true, child: Text(b.text, style: AppText.display(26))),
        ),
      ParagraphBlock b => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(b.text, style: AppText.body),
        ),
      BulletsBlock b => _Bullets(b.items),
      FormulaBlock b => _Formula(b),
      ExampleBlock b => _Example(b),
      PitfallBlock b => _Pitfall(b.text),
      GraphBlock b => _GraphFigure(b),
    };
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets(this.items);

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 10, right: 12),
                    child: Icon(Icons.square, size: 6, color: AppColors.primary),
                  ),
                  Expanded(child: Text(item, style: AppText.body)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Formula extends StatelessWidget {
  const _Formula(this.block);

  final FormulaBlock block;

  @override
  Widget build(BuildContext context) {
    final caption = block.caption;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        border: const Border(left: BorderSide(color: AppColors.primary, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(block.formula, style: AppText.math(24)),
          if (caption != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(caption, style: AppText.muted),
            ),
        ],
      ),
    );
  }
}

class _Example extends StatelessWidget {
  const _Example(this.block);

  final ExampleBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 14),
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: const BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: Brand.hairline)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(block.title.toUpperCase(), style: AppText.label),
          const SizedBox(height: 8),
          Text(block.problem, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          for (var i = 0; i < block.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 28,
                    child: Text('${i + 1}.', style: AppText.math(17, color: AppColors.primary)),
                  ),
                  Expanded(child: Text(block.steps[i], style: AppText.body.copyWith(fontSize: 15))),
                ],
              ),
            ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.08),
              border: const Border(left: BorderSide(color: AppColors.success, width: 3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline, color: AppColors.success, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(block.result, style: AppText.body.copyWith(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Pitfall extends StatelessWidget {
  const _Pitfall(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.error, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ERROR FRECUENTE', style: AppText.label.copyWith(color: AppColors.error)),
          const SizedBox(height: 4),
          Text(text, style: AppText.body.copyWith(fontSize: 15)),
        ],
      ),
    );
  }
}

class _GraphFigure extends StatelessWidget {
  const _GraphFigure(this.block);

  final GraphBlock block;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GraphView(
            curves: block.curves,
            halfRange: block.halfRange,
            points: block.points,
            aspectRatio: 1.5,
          ),
          const SizedBox(height: 8),
          Text(block.caption, style: AppText.muted.copyWith(fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}
