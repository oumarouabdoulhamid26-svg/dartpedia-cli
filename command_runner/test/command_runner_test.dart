import 'package:test/test.dart';

// Définition de la classe Awesome (manquante dans ton code original)
class Awesome {
  bool get isAwesome => true;
}

void main() {
  group('A group of tests', () {
    final awesome = Awesome();

    setUp(() {
      // Additional setup goes here.
    });

    test('First Test', () {
      expect(awesome.isAwesome, isTrue);
    });
  });
}