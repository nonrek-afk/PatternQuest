import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/services.dart' show rootBundle;

List<Map<String, dynamic>> _generatePatternForLevel({
  required int levelId,
  required int seed,
  required int segments,
}) {
  final rnd = math.Random(seed);
  final pattern = <Map<String, dynamic>>[];

  List<int> allowedAnglesDeg;
  if (levelId <= 10) {
    allowedAnglesDeg = [0, 90, 180, 270];
  } else if (levelId <= 25) {
    allowedAnglesDeg = List<int>.generate(8, (i) => i * 45);
  } else if (levelId <= 60) {
    allowedAnglesDeg = List<int>.generate(12, (i) => i * 30);
  } else {
    allowedAnglesDeg = List<int>.generate(24, (i) => i * 15);
  }

  double baseLen = 80 + math.min(levelId, 40) * 2.0;

  int? prevAngle;
  for (int s = 0; s < segments; s++) {
    int angle = allowedAnglesDeg[rnd.nextInt(allowedAnglesDeg.length)];
    if (prevAngle != null) {
      int tries = 0;
      while ((((angle - prevAngle!) % 360) + 360) % 360 == 180 && tries < 6) {
        angle = allowedAnglesDeg[rnd.nextInt(allowedAnglesDeg.length)];
        tries++;
      }
    }
    final jitter = rnd.nextDouble() * (10 + levelId * 0.6);
    final length = baseLen + jitter;
    pattern.add({"angle": angle, "length": length.round()});
    prevAngle = angle;
    baseLen += 1.5;
  }

  return pattern;
}

Future<List<Map<String, dynamic>>> loadLevelsManifest() async {
  final text = await rootBundle.loadString('assets/patterns/levels.json');
  final jsonMap = json.decode(text) as Map<String, dynamic>;
  final List levels = (jsonMap['levels'] as List?) ?? [];
  final autogen = jsonMap['autogen'] as Map<String, dynamic>?;

  final out = <Map<String, dynamic>>[];

  for (final e in levels) {
    final m = Map<String, dynamic>.from(e as Map);
    out.add(m);
  }

  if (autogen != null) {
    final fromId = autogen['fromId'] as int;
    final toId = autogen['toId'] as int;
    final seedStart = autogen['seedStart'] as int;
    final seedStep = autogen['seedStep'] as int;
    final segmentsStart = autogen['segmentsStart'] as int;
    final segmentsEvery = autogen['segmentsEvery'] as int;
    final segmentsCap = autogen['segmentsCap'] as int;
    final goldBaseMs = autogen['goldBaseMs'] as int;
    final goldStepMs = autogen['goldStepMs'] as int;
    final silverDeltaMs = autogen['silverDeltaMs'] as int;

    for (int id = fromId; id <= toId; id++) {
      final exists = out.any((l) => l['id'] == id);
      if (exists) continue;

      final segments = math.min(segmentsStart + ((id - 1) ~/ segmentsEvery), segmentsCap);
      final seed = seedStart + id * seedStep;
      final goldMs = goldBaseMs + id * goldStepMs;
      final silverMs = goldMs + silverDeltaMs;

      final names = _themedNamesFor(id: id, seed: seed, segments: segments);

      out.add({
        "id": id,
        "name": names["en"],
        "name_en": names["en"],
        "name_pl": names["pl"],
        "goldMs": goldMs,
        "silverMs": silverMs,
        "seed": seed,
        "segments": segments
      });
    }
  }

  out.sort((a, b) => (a['id'] as int).compareTo(b['id'] as int));
  return out;
}

List<Map<String, dynamic>> materializePatternIfMissing(Map<String, dynamic> level) {
  if (level.containsKey('pattern')) {
    final List raw = level['pattern'] as List;
    return raw.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }
  final id = level['id'] as int;
  final seed = level['seed'] as int;
  final segments = level['segments'] as int;
  return _generatePatternForLevel(levelId: id, seed: seed, segments: segments);
}

Map<String, String> _themedNamesFor({required int id, required int seed, required int segments}) {
  final tier = (id <= 10) ? 1 : (id <= 25) ? 2 : (id <= 60) ? 3 : 4;
  final rnd = math.Random(seed ^ (segments << 7) ^ id);

  final enPools = <int, List<String>>{
    1: [
      "Right-Angle Run", "Corner Quest", "Block Walk", "Ladder Steps",
      "Box Trail", "Square Dance", "Grid March", "Corner Sprint"
    ],
    2: [
      "Diamond Path", "Skew Lines", "Kite Weave", "Tilted Lanes",
      "Slash Route", "Oblique Grid", "X-Track", "Skew Bridge"
    ],
    3: [
      "Zigzag Parade", "Chevron Rush", "Saw Ridge", "Spire Drift",
      "Weaveway", "Angle Cascade", "Switchback", "Sawtooth Run"
    ],
    4: [
      "Spiral Drift", "Whirl Maze", "Galaxy Thread", "Fine Weave",
      "Lattice Storm", "Vortex Trace", "Quill Storm", "Helix Net"
    ],
  };

  final plPools = <int, List<String>>{
    1: [
      "Kątowy bieg", "Róg za rogiem", "Kwadratowy szlak", "Drabinka",
      "Pudełkowa trasa", "Taniec siatki", "Marsz po kratce", "Sprint po rogach"
    ],
    2: [
      "Diamentowa ścieżka", "Skośne linie", "Splot latawca", "Przechylone pasy",
      "Skośny szlak", "Skośna siatka", "Tor X", "Skośny most"
    ],
    3: [
      "Parada zygzaków", "Szewronowy pęd", "Piłowana grań", "Spiralny dryf",
      "Tkany trakt", "Kaskada kątów", "Serpentyna", "Piłoząbny bieg"
    ],
    4: [
      "Spiralny dryf", "Wir labiryntu", "Galaktyczna nić", "Gęsty splot",
      "Burza kratownic", "Trop wiru", "Piórowa burza", "Sieć helisy"
    ],
  };

  final enList = enPools[tier]!;
  final plList = plPools[tier]!;
  final idx = rnd.nextInt(enList.length);

  final suffix = _roman(((id - (tier == 1 ? 4 : tier == 2 ? 11 : tier == 3 ? 26 : 61)) ~/ enList.length) + 1);
  final hasSuffix = ((id % enList.length) == 0) || (id > (tier == 1 ? 10 : tier == 2 ? 25 : tier == 3 ? 60 : 100));

  final en = enList[idx] + (hasSuffix ? " $suffix" : "");
  final pl = plList[idx] + (hasSuffix ? " $suffix" : "");
  return {"en": en, "pl": pl};
}

String _roman(int n) {
  final map = {
    1000: "M", 900: "CM", 500: "D", 400: "CD",
    100: "C", 90: "XC", 50: "L", 40: "XL",
    10: "X", 9: "IX", 5: "V", 4: "IV", 1: "I",
  };
  var num = n.clamp(1, 3999);
  final buf = StringBuffer();
  map.forEach((k, v) {
    while (num >= k) {
      buf.write(v);
      num -= k;
    }
  });
  return buf.toString();
}
