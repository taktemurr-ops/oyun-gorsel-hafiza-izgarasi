import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_gorsel_hafiza_izgarasi/oyun_gorsel_hafiza_izgarasi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(gorselHafizaConfig.title.length, 33);
    expect(gorselHafizaConfig.tagline.length, 33);
    for (final s in gorselHafizaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(gorselHafizaConfig.gameId, gorselHafizaId);
    expect(gorselHafizaRules.gameId, gorselHafizaId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(gorselHafizaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: gorselHafizaId, optionalMechanics: gorselHafizaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(gorselHafizaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
