import 'package:flutter_test/flutter_test.dart';
import 'package:space/data/celestial_data.dart';

void main() {
  group('CelestialData Tests', () {
    test('Contains exactly 9 celestial bodies', () {
      expect(CelestialData.bodies.length, equals(9));
    });

    test('Includes Sun as a star', () {
      final sun = CelestialData.bodies.firstWhere((b) => b.name == 'Sun');
      expect(sun.isSun, isTrue);
      expect(sun.modelPath, equals('assets/models/sun.glb'));
      expect(sun.imagePath, equals('assets/images/sun.png'));
    });

    test('Includes Earth with correct parameters', () {
      final earth = CelestialData.bodies.firstWhere((b) => b.name == 'Earth');
      expect(earth.isSun, isFalse);
      expect(earth.modelPath, equals('assets/models/earth.glb'));
      expect(earth.distance, equals('149,598,026 km'));
      expect(earth.gravity, equals('9.81 m/s²'));
    });

    test('All celestial bodies have non-empty required fields', () {
      for (final body in CelestialData.bodies) {
        expect(body.name, isNotEmpty);
        expect(body.title, isNotEmpty);
        expect(body.about, isNotEmpty);
        expect(body.imagePath, isNotEmpty);
        expect(body.modelPath, isNotEmpty);
        expect(body.distance, isNotEmpty);
        expect(body.dayLength, isNotEmpty);
        expect(body.orbitalPeriod, isNotEmpty);
        expect(body.radius, isNotEmpty);
        expect(body.mass, isNotEmpty);
        expect(body.gravity, isNotEmpty);
        expect(body.surfaceArea, isNotEmpty);
      }
    });
  });
}
