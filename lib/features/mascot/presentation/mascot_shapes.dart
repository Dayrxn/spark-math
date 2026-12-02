// GENERADO por tool/mascot_gen.py. No editar a mano: regenera con el script.
// Espacio de coordenadas 0..100 (y hacia abajo).
import 'dart:ui';

import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_model.dart';

abstract final class MascotShapes {
  static const String furRegion = 'M 0 0 L 51 0 L 52 26 L 55 36 L 49 44 L 54 52 L 48 60 L 53 68 L 47 76 L 50 86 L 49 100 L 0 100 Z';
  static const String metalRegion = 'M 51 0 L 52 26 L 55 36 L 49 44 L 54 52 L 48 60 L 53 68 L 47 76 L 50 86 L 49 100 L 100 100 L 100 0 Z';
  static const List<String> silhouettes = [
    'M 18 50 C 13 36 13 22 16 10 C 26 14 37 23 44 35 Z',
    'M 82 50 C 87 36 87 22 84 10 C 74 14 63 23 56 35 Z',
    'M 27 85 C 22 91 19 96 19 100 L 81 100 C 81 96 78 91 73 85 Z',
    'M 15 58 C 15 42 28 32 50 32 C 72 32 85 42 85 58 C 85 74 70 85 50 85 C 30 85 15 74 15 58 Z',
  ];

  static const double eyeLeftX = 37.5;
  static const double eyeRightX = 62.5;
  static const double eyeY = 56.5;

  static const Map<MascotInk, Color> inkColors = {
    MascotInk.fur: Color(0xFFF2F6FB),
    MascotInk.furTone: Color(0xFFD3DEEC),
    MascotInk.furStripe: Color(0xFF5A78A3),
    MascotInk.furInner: Color(0xFFB4C4DA),
    MascotInk.metal: Color(0xFFC3CDDA),
    MascotInk.metalShade: Color(0xFFA2AEC0),
    MascotInk.metalLine: Color(0xFF7C8AA1),
    MascotInk.housing: Color(0xFF56657D),
    MascotInk.cavity: Color(0xFF0B1B34),
    MascotInk.outline: Color(0xFF2A4469),
    MascotInk.navy: Color(0xFF0B1B34),
    MascotInk.shadow: Color(0x55050B1A),
    MascotInk.cyan: Color(0xFF38D6FF),
    MascotInk.cyanSoft: Color(0x8038D6FF),
    MascotInk.cyanDim: Color(0x6638D6FF),
    MascotInk.blue: Color(0xFF2F7BFF),
    MascotInk.white: Color(0xFFFFFFFF),
    MascotInk.whisker: Color(0xFFB4C4DA),
    MascotInk.nose: Color(0xFF7F9BC0),
  };

  static final List<MascotLayer> base = [
    MascotLayer('M 18 50 C 13 36 13 22 16 10 C 26 14 37 23 44 35 Z', MascotInk.fur, clip: MascotClip.fur),
    MascotLayer('M 18 50 C 13 36 13 22 16 10 C 26 14 37 23 44 35 Z', MascotInk.metal, clip: MascotClip.metal),
    MascotLayer('M 18 50 C 13 36 13 22 16 10 C 26 14 37 23 44 35 Z', MascotInk.outline, width: 1),
    MascotLayer('M 82 50 C 87 36 87 22 84 10 C 74 14 63 23 56 35 Z', MascotInk.fur, clip: MascotClip.fur),
    MascotLayer('M 82 50 C 87 36 87 22 84 10 C 74 14 63 23 56 35 Z', MascotInk.metal, clip: MascotClip.metal),
    MascotLayer('M 82 50 C 87 36 87 22 84 10 C 74 14 63 23 56 35 Z', MascotInk.outline, width: 1),
    MascotLayer('M 27 85 C 22 91 19 96 19 100 L 81 100 C 81 96 78 91 73 85 Z', MascotInk.fur, clip: MascotClip.fur),
    MascotLayer('M 27 85 C 22 91 19 96 19 100 L 81 100 C 81 96 78 91 73 85 Z', MascotInk.metal, clip: MascotClip.metal),
    MascotLayer('M 27 85 C 22 91 19 96 19 100 L 81 100 C 81 96 78 91 73 85 Z', MascotInk.outline, width: 1),
    MascotLayer('M 27 85 C 38 93 62 93 73 85 C 62 89 38 89 27 85 Z', MascotInk.shadow),
    MascotLayer('M 15 58 C 15 42 28 32 50 32 C 72 32 85 42 85 58 C 85 74 70 85 50 85 C 30 85 15 74 15 58 Z', MascotInk.fur, clip: MascotClip.fur),
    MascotLayer('M 15 58 C 15 42 28 32 50 32 C 72 32 85 42 85 58 C 85 74 70 85 50 85 C 30 85 15 74 15 58 Z', MascotInk.metal, clip: MascotClip.metal),
    MascotLayer('M 15 58 C 15 42 28 32 50 32 C 72 32 85 42 85 58 C 85 74 70 85 50 85 C 30 85 15 74 15 58 Z', MascotInk.outline, width: 1),
    MascotLayer('M 22 44 C 19 34 19 26 20 19 C 27 23 34 29 38 36 Z', MascotInk.furInner, clip: MascotClip.fur),
    MascotLayer('M 17 66 C 18 76 28 84 42 84.5 C 30 80 22 74 17 66 Z', MascotInk.furTone, clip: MascotClip.fur),
    MascotLayer('M 44 34.5 Q 45.5 39 44 43', MascotInk.furStripe, width: 1.6, clip: MascotClip.fur),
    MascotLayer('M 38.5 36 Q 40.5 40.5 39 44.5', MascotInk.furStripe, width: 1.6, clip: MascotClip.fur),
    MascotLayer('M 33 38.5 Q 35.5 42 34 46', MascotInk.furStripe, width: 1.6, clip: MascotClip.fur),
    MascotLayer('M 17 66 Q 21 66 23 70', MascotInk.furTone, width: 1.2, clip: MascotClip.fur),
    MascotLayer('M 18 72 Q 23 72 26 77', MascotInk.furTone, width: 1.2, clip: MascotClip.fur),
    MascotLayer('M 33 92 Q 36 94 35 98', MascotInk.furTone, width: 1.2, clip: MascotClip.fur),
    MascotLayer('M 41 91 Q 44 94 43 99', MascotInk.furTone, width: 1.2, clip: MascotClip.fur),
    MascotLayer('M 50 85 C 70 85 85 74 85 58 C 82 72 68 80.5 50 81 Z', MascotInk.metalShade, clip: MascotClip.metal),
    MascotLayer('M 78 44 C 81 34 81 26 80 19 C 73 23 66 29 62 36 Z', MascotInk.cavity, clip: MascotClip.metal),
    MascotLayer('M 79 42 C 81.5 34 81.5 27 80.5 20.5', MascotInk.cyan, width: 1, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 76 39 L 73 35 L 69.5 35', MascotInk.cyan, width: 0.8, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 58 36 C 66 38 76 42 82 50', MascotInk.metalLine, width: 1.1, clip: MascotClip.metal),
    MascotLayer('M 60 79 C 68 79 77 73 82 62', MascotInk.metalLine, width: 1.1, clip: MascotClip.metal),
    MascotLayer('M 79.9 70 C 79.9 70.5 79.5 70.9 79 70.9 C 78.5 70.9 78.1 70.5 78.1 70 C 78.1 69.5 78.5 69.1 79 69.1 C 79.5 69.1 79.9 69.5 79.9 70 Z', MascotInk.metalLine, clip: MascotClip.metal),
    MascotLayer('M 74.9 40.5 C 74.9 41 74.5 41.4 74 41.4 C 73.5 41.4 73.1 41 73.1 40.5 C 73.1 40 73.5 39.6 74 39.6 C 74.5 39.6 74.9 40 74.9 40.5 Z', MascotInk.metalLine, clip: MascotClip.metal),
    MascotLayer('M 70 60 L 75 60 L 78 64 L 82 64', MascotInk.cyan, width: 0.9, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 83.05 64 C 83.05 64.58 82.58 65.05 82 65.05 C 81.42 65.05 80.95 64.58 80.95 64 C 80.95 63.42 81.42 62.95 82 62.95 C 82.58 62.95 83.05 63.42 83.05 64 Z', MascotInk.cyan, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 66 72 L 72 72 L 75 76 L 79 76', MascotInk.cyan, width: 0.9, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 80.05 76 C 80.05 76.58 79.58 77.05 79 77.05 C 78.42 77.05 77.95 76.58 77.95 76 C 77.95 75.42 78.42 74.95 79 74.95 C 79.58 74.95 80.05 75.42 80.05 76 Z', MascotInk.cyan, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 58 90 L 78 90', MascotInk.metalLine, width: 1, clip: MascotClip.metal),
    MascotLayer('M 66.4 95 C 66.4 96.88 64.88 98.4 63 98.4 C 61.12 98.4 59.6 96.88 59.6 95 C 59.6 93.12 61.12 91.6 63 91.6 C 64.88 91.6 66.4 93.12 66.4 95 Z', MascotInk.housing, clip: MascotClip.metal),
    MascotLayer('M 65.6 95 C 65.6 96.44 64.44 97.6 63 97.6 C 61.56 97.6 60.4 96.44 60.4 95 C 60.4 93.56 61.56 92.4 63 92.4 C 64.44 92.4 65.6 93.56 65.6 95 Z', MascotInk.cavity, clip: MascotClip.metal),
    MascotLayer('M 64.4 95 C 64.4 95.77 63.77 96.4 63 96.4 C 62.23 96.4 61.6 95.77 61.6 95 C 61.6 94.23 62.23 93.6 63 93.6 C 63.77 93.6 64.4 94.23 64.4 95 Z', MascotInk.cyan, clip: MascotClip.metal, pulse: true),
    MascotLayer('M 86.6 10.5 C 86.6 11.94 85.44 13.1 84 13.1 C 82.56 13.1 81.4 11.94 81.4 10.5 C 81.4 9.06 82.56 7.9 84 7.9 C 85.44 7.9 86.6 9.06 86.6 10.5 Z', MascotInk.cyanSoft, pulse: true),
    MascotLayer('M 85.4 10.5 C 85.4 11.27 84.77 11.9 84 11.9 C 83.23 11.9 82.6 11.27 82.6 10.5 C 82.6 9.73 83.23 9.1 84 9.1 C 84.77 9.1 85.4 9.73 85.4 10.5 Z', MascotInk.cyan, pulse: true),
    MascotLayer('M 52 26 L 55 36 L 49 44 L 54 52 L 48 60 L 53 68 L 47 76 L 50 86 L 49 100', MascotInk.cyan, width: 0.7, clip: MascotClip.sil, pulse: true),
    MascotLayer('M 46.5 64.4 C 48 63 52 63 53.5 64.4 C 53 66.6 51.5 68 50 68.5 C 48.5 68 47 66.6 46.5 64.4 Z', MascotInk.nose),
    MascotLayer('M 20 64 L 3 60', MascotInk.whisker, width: 0.9),
    MascotLayer('M 19 68 L 2 68', MascotInk.whisker, width: 0.9),
    MascotLayer('M 20 72 L 5 76', MascotInk.whisker, width: 0.9),
    MascotLayer('M 80 64 L 97 60', MascotInk.cyanSoft, width: 0.9),
    MascotLayer('M 81 68 L 98 68', MascotInk.cyanSoft, width: 0.9),
    MascotLayer('M 80 72 L 95 76', MascotInk.cyanSoft, width: 0.9),
    MascotLayer('M 98 60 C 98 60.55 97.55 61 97 61 C 96.45 61 96 60.55 96 60 C 96 59.45 96.45 59 97 59 C 97.55 59 98 59.45 98 60 Z', MascotInk.cyan, pulse: true),
    MascotLayer('M 99 68 C 99 68.55 98.55 69 98 69 C 97.45 69 97 68.55 97 68 C 97 67.45 97.45 67 98 67 C 98.55 67 99 67.45 99 68 Z', MascotInk.cyan, pulse: true),
    MascotLayer('M 96 76 C 96 76.55 95.55 77 95 77 C 94.45 77 94 76.55 94 76 C 94 75.45 94.45 75 95 75 C 95.55 75 96 75.45 96 76 Z', MascotInk.cyan, pulse: true),
  ];

  static final Map<MascotMood, MascotMoodSpec> moods = {
    MascotMood.idle: MascotMoodSpec(
      tilt: 0,
      blinks: true,
      face: [
        MascotLayer('M 50 68.5 L 50 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 47.5 73.5 43.5 73 42.5 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 52.5 73.5 56.5 73 57.5 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 47 Q 38 43.5 44 46.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 46.5 Q 62 43.5 69 47', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 39.13 56.5 C 39.13 59.06 38.4 61.14 37.5 61.14 C 36.6 61.14 35.87 59.06 35.87 56.5 C 35.87 53.94 36.6 51.86 37.5 51.86 C 38.4 51.86 39.13 53.94 39.13 56.5 Z', MascotInk.navy),
        MascotLayer('M 36.73 54.26 C 36.73 54.93 36.19 55.47 35.52 55.47 C 34.86 55.47 34.32 54.93 34.32 54.26 C 34.32 53.6 34.86 53.06 35.52 53.06 C 36.19 53.06 36.73 53.6 36.73 54.26 Z', MascotInk.white),
        MascotLayer('M 43.95 56.5 C 43.95 60.35 41.06 63.47 37.5 63.47 C 33.94 63.47 31.05 60.35 31.05 56.5 C 31.05 52.65 33.94 49.53 37.5 49.53 C 41.06 49.53 43.95 52.65 43.95 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 69.9 56.5 C 69.9 60.58 66.58 63.9 62.5 63.9 C 58.42 63.9 55.1 60.58 55.1 56.5 C 55.1 52.42 58.42 49.1 62.5 49.1 C 66.58 49.1 69.9 52.42 69.9 56.5 Z', MascotInk.housing),
        MascotLayer('M 68.35 56.5 C 68.35 59.73 65.73 62.35 62.5 62.35 C 59.27 62.35 56.65 59.73 56.65 56.5 C 56.65 53.27 59.27 50.65 62.5 50.65 C 65.73 50.65 68.35 53.27 68.35 56.5 Z', MascotInk.cavity),
        MascotLayer('M 66.46 56.5 C 66.46 58.68 64.68 60.46 62.5 60.46 C 60.32 60.46 58.54 58.68 58.54 56.5 C 58.54 54.32 60.32 52.54 62.5 52.54 C 64.68 52.54 66.46 54.32 66.46 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 64.56 56.5 C 64.56 57.64 63.64 58.56 62.5 58.56 C 61.36 58.56 60.44 57.64 60.44 56.5 C 60.44 55.36 61.36 54.44 62.5 54.44 C 63.64 54.44 64.56 55.36 64.56 56.5 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.41 54.26 C 61.41 54.71 61.05 55.06 60.61 55.06 C 60.17 55.06 59.81 54.71 59.81 54.26 C 59.81 53.82 60.17 53.46 60.61 53.46 C 61.05 53.46 61.41 53.82 61.41 54.26 Z', MascotInk.white),
        MascotLayer('M 68.43 56.5 L 69.64 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 62.43 L 62.5 63.64', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 56.57 56.5 L 55.36 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 50.57 L 62.5 49.36', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [

      ],
    ),
    MascotMood.curiosity: MascotMoodSpec(
      tilt: -4,
      blinks: true,
      face: [
        MascotLayer('M 50 68.5 L 50 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 48 72.5 45.5 72.5 44.5 70.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 52 72.5 54.5 72.5 55.5 70.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 45 Q 38 41 44 44.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.82 56.5 C 43.82 60.3 40.99 63.37 37.5 63.37 C 34.01 63.37 31.18 60.3 31.18 56.5 C 31.18 52.7 34.01 49.63 37.5 49.63 C 40.99 49.63 43.82 52.7 43.82 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.82 56.5 C 43.82 60.3 40.99 63.37 37.5 63.37 C 34.01 63.37 31.18 60.3 31.18 56.5 C 31.18 52.7 34.01 49.63 37.5 49.63 C 40.99 49.63 43.82 52.7 43.82 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 40.83 55 C 40.83 57.77 40.1 60.02 39.2 60.02 C 38.3 60.02 37.57 57.77 37.57 55 C 37.57 52.23 38.3 49.98 39.2 49.98 C 40.1 49.98 40.83 52.23 40.83 55 Z', MascotInk.navy),
        MascotLayer('M 38.43 52.76 C 38.43 53.43 37.89 53.97 37.22 53.97 C 36.56 53.97 36.02 53.43 36.02 52.76 C 36.02 52.1 36.56 51.56 37.22 51.56 C 37.89 51.56 38.43 52.1 38.43 52.76 Z', MascotInk.white),
        MascotLayer('M 44.47 56.5 C 44.47 60.66 41.35 64.02 37.5 64.02 C 33.65 64.02 30.53 60.66 30.53 56.5 C 30.53 52.34 33.65 48.98 37.5 48.98 C 41.35 48.98 44.47 52.34 44.47 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 70.34 56.5 C 70.34 60.83 66.83 64.34 62.5 64.34 C 58.17 64.34 54.66 60.83 54.66 56.5 C 54.66 52.17 58.17 48.66 62.5 48.66 C 66.83 48.66 70.34 52.17 70.34 56.5 Z', MascotInk.housing),
        MascotLayer('M 68.7 56.5 C 68.7 59.92 65.92 62.7 62.5 62.7 C 59.08 62.7 56.3 59.92 56.3 56.5 C 56.3 53.08 59.08 50.3 62.5 50.3 C 65.92 50.3 68.7 53.08 68.7 56.5 Z', MascotInk.cavity),
        MascotLayer('M 66.69 56.5 C 66.69 58.82 64.82 60.69 62.5 60.69 C 60.18 60.69 58.31 58.82 58.31 56.5 C 58.31 54.18 60.18 52.31 62.5 52.31 C 64.82 52.31 66.69 54.18 66.69 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 65.71 55.6 C 65.71 56.81 64.73 57.79 63.52 57.79 C 62.31 57.79 61.33 56.81 61.33 55.6 C 61.33 54.39 62.31 53.41 63.52 53.41 C 64.73 53.41 65.71 54.39 65.71 55.6 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.29 54.13 C 61.29 54.57 60.94 54.93 60.49 54.93 C 60.05 54.93 59.69 54.57 59.69 54.13 C 59.69 53.69 60.05 53.33 60.49 53.33 C 60.94 53.33 61.29 53.69 61.29 54.13 Z', MascotInk.white),
        MascotLayer('M 68.79 56.5 L 70.07 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 62.79 L 62.5 64.07', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 56.21 56.5 L 54.93 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 50.21 L 62.5 48.93', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [

      ],
    ),
    MascotMood.thinking: MascotMoodSpec(
      tilt: 3,
      blinks: true,
      face: [
        MascotLayer('M 45 71.5 L 55 71.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 47 Q 38 43.5 44 46.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 37.27 54.5 C 37.27 57.06 36.61 59.14 35.8 59.14 C 34.99 59.14 34.33 57.06 34.33 54.5 C 34.33 51.94 34.99 49.86 35.8 49.86 C 36.61 49.86 37.27 51.94 37.27 54.5 Z', MascotInk.navy),
        MascotLayer('M 35.03 52.26 C 35.03 52.93 34.49 53.47 33.82 53.47 C 33.16 53.47 32.62 52.93 32.62 52.26 C 32.62 51.6 33.16 51.06 33.82 51.06 C 34.49 51.06 35.03 51.6 35.03 52.26 Z', MascotInk.white),
        MascotLayer('M 43.95 56.5 C 43.95 60.35 41.06 63.47 37.5 63.47 C 33.94 63.47 31.05 60.35 31.05 56.5 C 31.05 52.65 33.94 49.53 37.5 49.53 C 41.06 49.53 43.95 52.65 43.95 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 69.9 56.5 C 69.9 60.58 66.58 63.9 62.5 63.9 C 58.42 63.9 55.1 60.58 55.1 56.5 C 55.1 52.42 58.42 49.1 62.5 49.1 C 66.58 49.1 69.9 52.42 69.9 56.5 Z', MascotInk.housing),
        MascotLayer('M 68.35 56.5 C 68.35 59.73 65.73 62.35 62.5 62.35 C 59.27 62.35 56.65 59.73 56.65 56.5 C 56.65 53.27 59.27 50.65 62.5 50.65 C 65.73 50.65 68.35 53.27 68.35 56.5 Z', MascotInk.cavity),
        MascotLayer('M 66.46 56.5 C 66.46 58.68 64.68 60.46 62.5 60.46 C 60.32 60.46 58.54 58.68 58.54 56.5 C 58.54 54.32 60.32 52.54 62.5 52.54 C 64.68 52.54 66.46 54.32 66.46 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 63.54 55.3 C 63.54 56.44 62.62 57.36 61.48 57.36 C 60.34 57.36 59.42 56.44 59.42 55.3 C 59.42 54.16 60.34 53.24 61.48 53.24 C 62.62 53.24 63.54 54.16 63.54 55.3 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.41 54.26 C 61.41 54.71 61.05 55.06 60.61 55.06 C 60.17 55.06 59.81 54.71 59.81 54.26 C 59.81 53.82 60.17 53.46 60.61 53.46 C 61.05 53.46 61.41 53.82 61.41 54.26 Z', MascotInk.white),
        MascotLayer('M 68.43 56.5 L 69.64 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 62.43 L 62.5 63.64', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 56.57 56.5 L 55.36 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 50.57 L 62.5 49.36', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [
        MascotLayer('M 45.3 21 C 45.3 21.72 44.72 22.3 44 22.3 C 43.28 22.3 42.7 21.72 42.7 21 C 42.7 20.28 43.28 19.7 44 19.7 C 44.72 19.7 45.3 20.28 45.3 21 Z', MascotInk.cyan),
        MascotLayer('M 51.8 15 C 51.8 15.99 50.99 16.8 50 16.8 C 49.01 16.8 48.2 15.99 48.2 15 C 48.2 14.01 49.01 13.2 50 13.2 C 50.99 13.2 51.8 14.01 51.8 15 Z', MascotInk.cyan),
        MascotLayer('M 59.3 8.5 C 59.3 9.77 58.27 10.8 57 10.8 C 55.73 10.8 54.7 9.77 54.7 8.5 C 54.7 7.23 55.73 6.2 57 6.2 C 58.27 6.2 59.3 7.23 59.3 8.5 Z', MascotInk.cyan),
      ],
    ),
    MascotMood.happy: MascotMoodSpec(
      tilt: 0,
      blinks: false,
      face: [
        MascotLayer('M 43 70 C 44 78 56 78 57 70 Z', MascotInk.navy),
        MascotLayer('M 47 75.2 C 49 77.8 51 77.8 53 75.2 C 51 73.6 49 73.6 47 75.2 Z', MascotInk.cyan),
        MascotLayer('M 31 45 Q 38 41 44 44.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 32.67 56.81 L 33.09 56.18 L 33.64 55.62 L 34.28 55.14 L 35.01 54.75 L 35.8 54.46 L 36.64 54.29 L 37.5 54.23 L 38.36 54.29 L 39.2 54.46 L 39.99 54.75 L 40.72 55.14 L 41.36 55.62 L 41.91 56.18 L 42.33 56.81', MascotInk.navy, width: 1.8),
      ],
      right: [
        MascotLayer('M 69.55 56.5 C 69.55 60.39 66.39 63.55 62.5 63.55 C 58.61 63.55 55.45 60.39 55.45 56.5 C 55.45 52.61 58.61 49.45 62.5 49.45 C 66.39 49.45 69.55 52.61 69.55 56.5 Z', MascotInk.housing, width: 1.3),
        MascotLayer('M 57.67 56.81 L 58.09 56.18 L 58.64 55.62 L 59.28 55.14 L 60.01 54.75 L 60.8 54.46 L 61.64 54.29 L 62.5 54.23 L 63.36 54.29 L 64.2 54.46 L 64.99 54.75 L 65.72 55.14 L 66.36 55.62 L 66.91 56.18 L 67.33 56.81', MascotInk.cyan, width: 2.2, pulse: true),
      ],
      overlay: [

      ],
    ),
    MascotMood.celebration: MascotMoodSpec(
      tilt: 0,
      blinks: false,
      face: [
        MascotLayer('M 43 70 C 44 78 56 78 57 70 Z', MascotInk.navy),
        MascotLayer('M 47 75.2 C 49 77.8 51 77.8 53 75.2 C 51 73.6 49 73.6 47 75.2 Z', MascotInk.cyan),
        MascotLayer('M 31 45 Q 38 41 44 44.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 32.67 56.81 L 33.09 56.18 L 33.64 55.62 L 34.28 55.14 L 35.01 54.75 L 35.8 54.46 L 36.64 54.29 L 37.5 54.23 L 38.36 54.29 L 39.2 54.46 L 39.99 54.75 L 40.72 55.14 L 41.36 55.62 L 41.91 56.18 L 42.33 56.81', MascotInk.navy, width: 1.8),
      ],
      right: [
        MascotLayer('M 69.55 56.5 C 69.55 60.39 66.39 63.55 62.5 63.55 C 58.61 63.55 55.45 60.39 55.45 56.5 C 55.45 52.61 58.61 49.45 62.5 49.45 C 66.39 49.45 69.55 52.61 69.55 56.5 Z', MascotInk.housing, width: 1.3),
        MascotLayer('M 57.67 56.81 L 58.09 56.18 L 58.64 55.62 L 59.28 55.14 L 60.01 54.75 L 60.8 54.46 L 61.64 54.29 L 62.5 54.23 L 63.36 54.29 L 64.2 54.46 L 64.99 54.75 L 65.72 55.14 L 66.36 55.62 L 66.91 56.18 L 67.33 56.81', MascotInk.cyan, width: 2.2, pulse: true),
      ],
      overlay: [
        MascotLayer('M 8 27.06 L 9.22 30.32 L 12.7 30.47 L 9.98 32.64 L 10.9 36 L 8 34.08 L 5.1 36 L 6.02 32.64 L 3.3 30.47 L 6.78 30.32 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 92 25.06 L 93.22 28.32 L 96.7 28.47 L 93.98 30.64 L 94.9 34 L 92 32.08 L 89.1 34 L 90.02 30.64 L 87.3 28.47 L 90.78 28.32 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 6 54.58 L 6.85 56.84 L 9.25 56.94 L 7.37 58.44 L 8.01 60.77 L 6 59.44 L 3.99 60.77 L 4.63 58.44 L 2.75 56.94 L 5.15 56.84 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 95 48.58 L 95.85 50.84 L 98.25 50.94 L 96.37 52.44 L 97.01 54.77 L 95 53.44 L 92.99 54.77 L 93.63 52.44 L 91.75 50.94 L 94.15 50.84 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 50 1.82 L 51.03 4.58 L 53.98 4.71 L 51.67 6.54 L 52.46 9.38 L 50 7.76 L 47.54 9.38 L 48.33 6.54 L 46.02 4.71 L 48.97 4.58 Z', MascotInk.cyan, pulse: true),
      ],
    ),
    MascotMood.encouragement: MascotMoodSpec(
      tilt: -3,
      blinks: true,
      face: [
        MascotLayer('M 50 68.5 L 50 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 48 72.5 45.5 72.5 44.5 70.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 52 72.5 54.5 72.5 55.5 70.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 49 Q 37 45 44 45', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 45 Q 63 45 69 49', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.35 56.5 C 43.35 59.59 40.73 62.1 37.5 62.1 C 34.27 62.1 31.65 59.59 31.65 56.5 C 31.65 53.41 34.27 50.9 37.5 50.9 C 40.73 50.9 43.35 53.41 43.35 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.35 56.5 C 43.35 59.59 40.73 62.1 37.5 62.1 C 34.27 62.1 31.65 59.59 31.65 56.5 C 31.65 53.41 34.27 50.9 37.5 50.9 C 40.73 50.9 43.35 53.41 43.35 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 39.13 56.5 C 39.13 58.76 38.4 60.59 37.5 60.59 C 36.6 60.59 35.87 58.76 35.87 56.5 C 35.87 54.24 36.6 52.41 37.5 52.41 C 38.4 52.41 39.13 54.24 39.13 56.5 Z', MascotInk.navy),
        MascotLayer('M 36.73 54.53 C 36.73 55.2 36.19 55.74 35.52 55.74 C 34.86 55.74 34.32 55.2 34.32 54.53 C 34.32 53.87 34.86 53.33 35.52 53.33 C 36.19 53.33 36.73 53.87 36.73 54.53 Z', MascotInk.white),
        MascotLayer('M 43.95 56.5 C 43.95 59.89 41.06 62.63 37.5 62.63 C 33.94 62.63 31.05 59.89 31.05 56.5 C 31.05 53.11 33.94 50.37 37.5 50.37 C 41.06 50.37 43.95 53.11 43.95 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 69.9 56.5 C 69.9 60.58 66.58 63.9 62.5 63.9 C 58.42 63.9 55.1 60.58 55.1 56.5 C 55.1 52.42 58.42 49.1 62.5 49.1 C 66.58 49.1 69.9 52.42 69.9 56.5 Z', MascotInk.housing),
        MascotLayer('M 68.35 56.5 C 68.35 59.73 65.73 62.35 62.5 62.35 C 59.27 62.35 56.65 59.73 56.65 56.5 C 56.65 53.27 59.27 50.65 62.5 50.65 C 65.73 50.65 68.35 53.27 68.35 56.5 Z', MascotInk.cavity),
        MascotLayer('M 66.46 56.5 C 66.46 58.68 64.68 60.46 62.5 60.46 C 60.32 60.46 58.54 58.68 58.54 56.5 C 58.54 54.32 60.32 52.54 62.5 52.54 C 64.68 52.54 66.46 54.32 66.46 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 64.56 56.5 C 64.56 57.64 63.64 58.56 62.5 58.56 C 61.36 58.56 60.44 57.64 60.44 56.5 C 60.44 55.36 61.36 54.44 62.5 54.44 C 63.64 54.44 64.56 55.36 64.56 56.5 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.41 54.26 C 61.41 54.71 61.05 55.06 60.61 55.06 C 60.17 55.06 59.81 54.71 59.81 54.26 C 59.81 53.82 60.17 53.46 60.61 53.46 C 61.05 53.46 61.41 53.82 61.41 54.26 Z', MascotInk.white),
        MascotLayer('M 68.43 56.5 L 69.64 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 62.43 L 62.5 63.64', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 56.57 56.5 L 55.36 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 50.57 L 62.5 49.36', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [

      ],
    ),
    MascotMood.hint: MascotMoodSpec(
      tilt: 0,
      blinks: true,
      face: [
        MascotLayer('M 50 68.5 L 50 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 47.5 73.5 43.5 73 42.5 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 50 70 C 52.5 73.5 56.5 73 57.5 70', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 47 Q 38 43.5 44 46.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.35 56.5 C 43.35 60.01 40.73 62.86 37.5 62.86 C 34.27 62.86 31.65 60.01 31.65 56.5 C 31.65 52.99 34.27 50.14 37.5 50.14 C 40.73 50.14 43.35 52.99 43.35 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 40.33 55.9 C 40.33 58.46 39.6 60.54 38.7 60.54 C 37.8 60.54 37.07 58.46 37.07 55.9 C 37.07 53.34 37.8 51.26 38.7 51.26 C 39.6 51.26 40.33 53.34 40.33 55.9 Z', MascotInk.navy),
        MascotLayer('M 37.93 53.66 C 37.93 54.33 37.39 54.87 36.72 54.87 C 36.06 54.87 35.52 54.33 35.52 53.66 C 35.52 53 36.06 52.46 36.72 52.46 C 37.39 52.46 37.93 53 37.93 53.66 Z', MascotInk.white),
        MascotLayer('M 43.95 56.5 C 43.95 60.35 41.06 63.47 37.5 63.47 C 33.94 63.47 31.05 60.35 31.05 56.5 C 31.05 52.65 33.94 49.53 37.5 49.53 C 41.06 49.53 43.95 52.65 43.95 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 69.9 56.5 C 69.9 60.58 66.58 63.9 62.5 63.9 C 58.42 63.9 55.1 60.58 55.1 56.5 C 55.1 52.42 58.42 49.1 62.5 49.1 C 66.58 49.1 69.9 52.42 69.9 56.5 Z', MascotInk.housing),
        MascotLayer('M 68.35 56.5 C 68.35 59.73 65.73 62.35 62.5 62.35 C 59.27 62.35 56.65 59.73 56.65 56.5 C 56.65 53.27 59.27 50.65 62.5 50.65 C 65.73 50.65 68.35 53.27 68.35 56.5 Z', MascotInk.cavity),
        MascotLayer('M 66.46 56.5 C 66.46 58.68 64.68 60.46 62.5 60.46 C 60.32 60.46 58.54 58.68 58.54 56.5 C 58.54 54.32 60.32 52.54 62.5 52.54 C 64.68 52.54 66.46 54.32 66.46 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 65.28 56.14 C 65.28 57.28 64.36 58.2 63.22 58.2 C 62.08 58.2 61.16 57.28 61.16 56.14 C 61.16 55 62.08 54.08 63.22 54.08 C 64.36 54.08 65.28 55 65.28 56.14 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.41 54.26 C 61.41 54.71 61.05 55.06 60.61 55.06 C 60.17 55.06 59.81 54.71 59.81 54.26 C 59.81 53.82 60.17 53.46 60.61 53.46 C 61.05 53.46 61.41 53.82 61.41 54.26 Z', MascotInk.white),
        MascotLayer('M 68.43 56.5 L 69.64 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 62.43 L 62.5 63.64', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 56.57 56.5 L 55.36 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 50.57 L 62.5 49.36', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [
        MascotLayer('M 56.2 15 C 56.2 18.42 53.42 21.2 50 21.2 C 46.58 21.2 43.8 18.42 43.8 15 C 43.8 11.58 46.58 8.8 50 8.8 C 53.42 8.8 56.2 11.58 56.2 15 Z', MascotInk.cyanSoft, pulse: true),
        MascotLayer('M 54.4 15 C 54.4 17.43 52.43 19.4 50 19.4 C 47.57 19.4 45.6 17.43 45.6 15 C 45.6 12.57 47.57 10.6 50 10.6 C 52.43 10.6 54.4 12.57 54.4 15 Z', MascotInk.cyan, width: 1.1),
        MascotLayer('M 47.5 21 L 52.5 21', MascotInk.cyan, width: 1.2),
        MascotLayer('M 48.2 23.4 L 51.8 23.4', MascotInk.cyan, width: 1),
      ],
    ),
    MascotMood.confused: MascotMoodSpec(
      tilt: 4,
      blinks: true,
      face: [
        MascotLayer('M 43 71.5 Q 46.5 68.5 50 71.5 Q 53.5 74.5 57 71.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 47 Q 38 43.5 44 46.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.93 56.5 C 43.93 60.37 41.05 63.5 37.5 63.5 C 33.95 63.5 31.07 60.37 31.07 56.5 C 31.07 52.63 33.95 49.5 37.5 49.5 C 41.05 49.5 43.93 52.63 43.93 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.93 56.5 C 43.93 60.37 41.05 63.5 37.5 63.5 C 33.95 63.5 31.07 60.37 31.07 56.5 C 31.07 52.63 33.95 49.5 37.5 49.5 C 41.05 49.5 43.93 52.63 43.93 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 39.93 56.5 C 39.93 59.32 39.2 61.61 38.3 61.61 C 37.4 61.61 36.67 59.32 36.67 56.5 C 36.67 53.68 37.4 51.39 38.3 51.39 C 39.2 51.39 39.93 53.68 39.93 56.5 Z', MascotInk.navy),
        MascotLayer('M 37.53 54.26 C 37.53 54.93 36.99 55.47 36.32 55.47 C 35.66 55.47 35.12 54.93 35.12 54.26 C 35.12 53.6 35.66 53.06 36.32 53.06 C 36.99 53.06 37.53 53.6 37.53 54.26 Z', MascotInk.white),
        MascotLayer('M 44.59 56.5 C 44.59 60.73 41.42 64.16 37.5 64.16 C 33.58 64.16 30.41 60.73 30.41 56.5 C 30.41 52.27 33.58 48.84 37.5 48.84 C 41.42 48.84 44.59 52.27 44.59 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 68.56 56.5 C 68.56 59.85 65.85 62.56 62.5 62.56 C 59.15 62.56 56.44 59.85 56.44 56.5 C 56.44 53.15 59.15 50.44 62.5 50.44 C 65.85 50.44 68.56 53.15 68.56 56.5 Z', MascotInk.housing),
        MascotLayer('M 67.3 56.5 C 67.3 59.15 65.15 61.3 62.5 61.3 C 59.85 61.3 57.7 59.15 57.7 56.5 C 57.7 53.85 59.85 51.7 62.5 51.7 C 65.15 51.7 67.3 53.85 67.3 56.5 Z', MascotInk.cavity),
        MascotLayer('M 65.74 56.5 C 65.74 58.29 64.29 59.74 62.5 59.74 C 60.71 59.74 59.26 58.29 59.26 56.5 C 59.26 54.71 60.71 53.26 62.5 53.26 C 64.29 53.26 65.74 54.71 65.74 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 64.67 56.5 C 64.67 57.43 63.91 58.19 62.98 58.19 C 62.05 58.19 61.29 57.43 61.29 56.5 C 61.29 55.57 62.05 54.81 62.98 54.81 C 63.91 54.81 64.67 55.57 64.67 56.5 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.75 54.67 C 61.75 55.11 61.39 55.47 60.95 55.47 C 60.51 55.47 60.15 55.11 60.15 54.67 C 60.15 54.22 60.51 53.87 60.95 53.87 C 61.39 53.87 61.75 54.22 61.75 54.67 Z', MascotInk.white),
        MascotLayer('M 67.37 56.5 L 68.35 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 61.37 L 62.5 62.35', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 57.63 56.5 L 56.65 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 51.63 L 62.5 50.65', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [
        MascotLayer('M 46 16 C 46 8 56 8 56 15 C 56 20 51 20 51 25', MascotInk.cyan, width: 1.7),
        MascotLayer('M 52.3 30 C 52.3 30.72 51.72 31.3 51 31.3 C 50.28 31.3 49.7 30.72 49.7 30 C 49.7 29.28 50.28 28.7 51 28.7 C 51.72 28.7 52.3 29.28 52.3 30 Z', MascotInk.cyan),
      ],
    ),
    MascotMood.focus: MascotMoodSpec(
      tilt: 0,
      blinks: true,
      face: [
        MascotLayer('M 45 71.5 L 55 71.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 45 L 44 48.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 48.5 L 69 45', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 43.35 56.5 C 43.35 58.68 40.73 60.45 37.5 60.45 C 34.27 60.45 31.65 58.68 31.65 56.5 C 31.65 54.32 34.27 52.55 37.5 52.55 C 40.73 52.55 43.35 54.32 43.35 56.5 Z', MascotInk.cyan),
        MascotLayer('M 43.35 56.5 C 43.35 58.68 40.73 60.45 37.5 60.45 C 34.27 60.45 31.65 58.68 31.65 56.5 C 31.65 54.32 34.27 52.55 37.5 52.55 C 40.73 52.55 43.35 54.32 43.35 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 39.13 56.5 C 39.13 58.09 38.4 59.38 37.5 59.38 C 36.6 59.38 35.87 58.09 35.87 56.5 C 35.87 54.91 36.6 53.62 37.5 53.62 C 38.4 53.62 39.13 54.91 39.13 56.5 Z', MascotInk.navy),
        MascotLayer('M 36.73 55.11 C 36.73 55.78 36.19 56.32 35.52 56.32 C 34.86 56.32 34.32 55.78 34.32 55.11 C 34.32 54.45 34.86 53.91 35.52 53.91 C 36.19 53.91 36.73 54.45 36.73 55.11 Z', MascotInk.white),
        MascotLayer('M 43.95 56.5 C 43.95 58.89 41.06 60.82 37.5 60.82 C 33.94 60.82 31.05 58.89 31.05 56.5 C 31.05 54.11 33.94 52.18 37.5 52.18 C 41.06 52.18 43.95 54.11 43.95 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 69.3 56.5 C 69.3 60.26 66.26 63.3 62.5 63.3 C 58.74 63.3 55.7 60.26 55.7 56.5 C 55.7 52.74 58.74 49.7 62.5 49.7 C 66.26 49.7 69.3 52.74 69.3 56.5 Z', MascotInk.housing),
        MascotLayer('M 67.88 56.5 C 67.88 59.47 65.47 61.88 62.5 61.88 C 59.53 61.88 57.12 59.47 57.12 56.5 C 57.12 53.53 59.53 51.12 62.5 51.12 C 65.47 51.12 67.88 53.53 67.88 56.5 Z', MascotInk.cavity),
        MascotLayer('M 65.51 56.5 C 65.51 58.16 64.16 59.51 62.5 59.51 C 60.84 59.51 59.49 58.16 59.49 56.5 C 59.49 54.84 60.84 53.49 62.5 53.49 C 64.16 53.49 65.51 54.84 65.51 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 64.4 56.5 C 64.4 57.55 63.55 58.4 62.5 58.4 C 61.45 58.4 60.6 57.55 60.6 56.5 C 60.6 55.45 61.45 54.6 62.5 54.6 C 63.55 54.6 64.4 55.45 64.4 56.5 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.56 54.44 C 61.56 54.88 61.2 55.24 60.76 55.24 C 60.32 55.24 59.96 54.88 59.96 54.44 C 59.96 54 60.32 53.64 60.76 53.64 C 61.2 53.64 61.56 54 61.56 54.44 Z', MascotInk.white),
        MascotLayer('M 67.96 56.5 L 69.07 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 61.96 L 62.5 63.07', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 57.04 56.5 L 55.93 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 51.04 L 62.5 49.93', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [

      ],
    ),
    MascotMood.sleep: MascotMoodSpec(
      tilt: 5,
      blinks: false,
      face: [
        MascotLayer('M 45 71.5 L 55 71.5', MascotInk.navy, width: 1.3),
        MascotLayer('M 31 49 Q 37 45 44 45', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 45 Q 63 45 69 49', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 42.33 57.17 L 41.91 57.73 L 41.36 58.23 L 40.72 58.65 L 39.99 59 L 39.2 59.25 L 38.36 59.4 L 37.5 59.46 L 36.64 59.4 L 35.8 59.25 L 35.01 59 L 34.28 58.65 L 33.64 58.23 L 33.09 57.73 L 32.67 57.17', MascotInk.navy, width: 1.8),
      ],
      right: [
        MascotLayer('M 69.55 56.5 C 69.55 60.39 66.39 63.55 62.5 63.55 C 58.61 63.55 55.45 60.39 55.45 56.5 C 55.45 52.61 58.61 49.45 62.5 49.45 C 66.39 49.45 69.55 52.61 69.55 56.5 Z', MascotInk.housing, width: 1.3),
        MascotLayer('M 67.33 57.17 L 66.91 57.73 L 66.36 58.23 L 65.72 58.65 L 64.99 59 L 64.2 59.25 L 63.36 59.4 L 62.5 59.46 L 61.64 59.4 L 60.8 59.25 L 60.01 59 L 59.28 58.65 L 58.64 58.23 L 58.09 57.73 L 57.67 57.17', MascotInk.cyanDim, width: 2.2),
      ],
      overlay: [
        MascotLayer('M 44 20 L 49 20 L 44 25 L 49 25', MascotInk.cyan, width: 1.3),
        MascotLayer('M 51 11 L 58 11 L 51 18 L 58 18', MascotInk.cyan, width: 1.3),
      ],
    ),
    MascotMood.surprise: MascotMoodSpec(
      tilt: 0,
      blinks: true,
      face: [
        MascotLayer('M 52.6 73 C 52.6 74.44 51.44 75.6 50 75.6 C 48.56 75.6 47.4 74.44 47.4 73 C 47.4 71.56 48.56 70.4 50 70.4 C 51.44 70.4 52.6 71.56 52.6 73 Z', MascotInk.navy),
        MascotLayer('M 31 45 Q 38 41 44 44.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 44.4 56.5 C 44.4 60.65 41.31 64.01 37.5 64.01 C 33.69 64.01 30.6 60.65 30.6 56.5 C 30.6 52.35 33.69 48.99 37.5 48.99 C 41.31 48.99 44.4 52.35 44.4 56.5 Z', MascotInk.cyan),
        MascotLayer('M 44.4 56.5 C 44.4 60.65 41.31 64.01 37.5 64.01 C 33.69 64.01 30.6 60.65 30.6 56.5 C 30.6 52.35 33.69 48.99 37.5 48.99 C 41.31 48.99 44.4 52.35 44.4 56.5 Z', MascotInk.blue, width: 0.9),
        MascotLayer('M 38.64 56.5 C 38.64 59.53 38.13 61.98 37.5 61.98 C 36.87 61.98 36.36 59.53 36.36 56.5 C 36.36 53.47 36.87 51.02 37.5 51.02 C 38.13 51.02 38.64 53.47 38.64 56.5 Z', MascotInk.navy),
        MascotLayer('M 36.73 54.26 C 36.73 54.93 36.19 55.47 35.52 55.47 C 34.86 55.47 34.32 54.93 34.32 54.26 C 34.32 53.6 34.86 53.06 35.52 53.06 C 36.19 53.06 36.73 53.6 36.73 54.26 Z', MascotInk.white),
        MascotLayer('M 45.11 56.5 C 45.11 61.04 41.7 64.72 37.5 64.72 C 33.3 64.72 29.89 61.04 29.89 56.5 C 29.89 51.96 33.3 48.28 37.5 48.28 C 41.7 48.28 45.11 51.96 45.11 56.5 Z', MascotInk.navy, width: 1),
      ],
      right: [
        MascotLayer('M 71.08 56.5 C 71.08 61.24 67.24 65.08 62.5 65.08 C 57.76 65.08 53.92 61.24 53.92 56.5 C 53.92 51.76 57.76 47.92 62.5 47.92 C 67.24 47.92 71.08 51.76 71.08 56.5 Z', MascotInk.housing),
        MascotLayer('M 69.28 56.5 C 69.28 60.25 66.25 63.28 62.5 63.28 C 58.75 63.28 55.72 60.25 55.72 56.5 C 55.72 52.75 58.75 49.72 62.5 49.72 C 66.25 49.72 69.28 52.75 69.28 56.5 Z', MascotInk.cavity),
        MascotLayer('M 67.89 56.5 C 67.89 59.48 65.48 61.89 62.5 61.89 C 59.52 61.89 57.11 59.48 57.11 56.5 C 57.11 53.52 59.52 51.11 62.5 51.11 C 65.48 51.11 67.89 53.52 67.89 56.5 Z', MascotInk.cyan, width: 1, pulse: true),
        MascotLayer('M 64.89 56.5 C 64.89 57.82 63.82 58.89 62.5 58.89 C 61.18 58.89 60.11 57.82 60.11 56.5 C 60.11 55.18 61.18 54.11 62.5 54.11 C 63.82 54.11 64.89 55.18 64.89 56.5 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 61.11 53.91 C 61.11 54.35 60.75 54.71 60.31 54.71 C 59.86 54.71 59.51 54.35 59.51 53.91 C 59.51 53.46 59.86 53.11 60.31 53.11 C 60.75 53.11 61.11 53.46 61.11 53.91 Z', MascotInk.white),
        MascotLayer('M 69.38 56.5 L 70.78 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 63.38 L 62.5 64.78', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 55.62 56.5 L 54.22 56.5', MascotInk.metalShade, width: 0.8),
        MascotLayer('M 62.5 49.62 L 62.5 48.22', MascotInk.metalShade, width: 0.8),
      ],
      overlay: [
        MascotLayer('M 50 8 L 50 21', MascotInk.cyan, width: 2.3),
        MascotLayer('M 51.5 27 C 51.5 27.83 50.83 28.5 50 28.5 C 49.17 28.5 48.5 27.83 48.5 27 C 48.5 26.17 49.17 25.5 50 25.5 C 50.83 25.5 51.5 26.17 51.5 27 Z', MascotInk.cyan),
      ],
    ),
    MascotMood.achievement: MascotMoodSpec(
      tilt: 0,
      blinks: false,
      face: [
        MascotLayer('M 43 70 C 44 78 56 78 57 70 Z', MascotInk.navy),
        MascotLayer('M 47 75.2 C 49 77.8 51 77.8 53 75.2 C 51 73.6 49 73.6 47 75.2 Z', MascotInk.cyan),
        MascotLayer('M 31 45 Q 38 41 44 44.5', MascotInk.navy, width: 1.5, clip: MascotClip.fur),
        MascotLayer('M 56 43 Q 62 38.5 69 43', MascotInk.metalLine, width: 1.7, clip: MascotClip.metal),
      ],
      left: [
        MascotLayer('M 32.67 56.81 L 33.09 56.18 L 33.64 55.62 L 34.28 55.14 L 35.01 54.75 L 35.8 54.46 L 36.64 54.29 L 37.5 54.23 L 38.36 54.29 L 39.2 54.46 L 39.99 54.75 L 40.72 55.14 L 41.36 55.62 L 41.91 56.18 L 42.33 56.81', MascotInk.navy, width: 1.8),
      ],
      right: [
        MascotLayer('M 69.55 56.5 C 69.55 60.39 66.39 63.55 62.5 63.55 C 58.61 63.55 55.45 60.39 55.45 56.5 C 55.45 52.61 58.61 49.45 62.5 49.45 C 66.39 49.45 69.55 52.61 69.55 56.5 Z', MascotInk.housing, width: 1.3),
        MascotLayer('M 57.67 56.81 L 58.09 56.18 L 58.64 55.62 L 59.28 55.14 L 60.01 54.75 L 60.8 54.46 L 61.64 54.29 L 62.5 54.23 L 63.36 54.29 L 64.2 54.46 L 64.99 54.75 L 65.72 55.14 L 66.36 55.62 L 66.91 56.18 L 67.33 56.81', MascotInk.cyan, width: 2.2, pulse: true),
      ],
      overlay: [
        MascotLayer('M 50 6 L 52 11.25 L 57.61 11.53 L 53.23 15.05 L 54.7 20.47 L 50 17.4 L 45.3 20.47 L 46.77 15.05 L 42.39 11.53 L 48 11.25 Z', MascotInk.white),
        MascotLayer('M 50 6 L 52 11.25 L 57.61 11.53 L 53.23 15.05 L 54.7 20.47 L 50 17.4 L 45.3 20.47 L 46.77 15.05 L 42.39 11.53 L 48 11.25 Z', MascotInk.cyan, width: 0.9),
        MascotLayer('M 8 27.82 L 9.03 30.58 L 11.98 30.71 L 9.67 32.54 L 10.46 35.38 L 8 33.76 L 5.54 35.38 L 6.33 32.54 L 4.02 30.71 L 6.97 30.58 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 92 25.82 L 93.03 28.58 L 95.98 28.71 L 93.67 30.54 L 94.46 33.38 L 92 31.76 L 89.54 33.38 L 90.33 30.54 L 88.02 28.71 L 90.97 28.58 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 30 2.96 L 30.75 4.96 L 32.89 5.06 L 31.22 6.4 L 31.79 8.46 L 30 7.28 L 28.21 8.46 L 28.78 6.4 L 27.11 5.06 L 29.25 4.96 Z', MascotInk.cyan, pulse: true),
        MascotLayer('M 70 1.96 L 70.75 3.96 L 72.89 4.06 L 71.22 5.4 L 71.79 7.46 L 70 6.28 L 68.21 7.46 L 68.78 5.4 L 67.11 4.06 L 69.25 3.96 Z', MascotInk.cyan, pulse: true),
      ],
    ),
  };
}
