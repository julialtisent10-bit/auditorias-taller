import 'dart:convert';
import 'dart:io';

import 'package:audit_app/features/plantillas/domain/entities/plantilla.dart';
import 'package:flutter_test/flutter_test.dart';

Plantilla _cargar() {
  final texto = File('assets/plantillas/plantilla_postventa_v2.json').readAsStringSync();
  return Plantilla.fromJson(json.decode(texto) as Map<String, dynamic>);
}

void main() {
  test('el cuestionario de postventa v2 es válido y tiene 52 preguntas en 7 áreas', () {
    final plantilla = _cargar();

    expect(plantilla.id, 'pl_postventa_2026_v2');
    expect(plantilla.areas, hasLength(7));
    expect(plantilla.totalPreguntas, 52);
    expect(plantilla.validar(), isEmpty);
  });

  test('ninguna pregunta exige foto y todas pesan lo mismo', () {
    final plantilla = _cargar();

    for (final p in plantilla.preguntas) {
      expect(p.fotoObligatoriaSi, isEmpty, reason: p.id);
      expect(p.peso, 1, reason: p.id);
    }
  });

  test('las preguntas de Responsable de centro retiradas ya no están', () {
    final textos = _cargar().preguntas.map((p) => p.texto).toSet();

    expect(textos, isNot(contains('Mejora continua implantada')));
    expect(textos, contains('Golden minute'));
  });
}
