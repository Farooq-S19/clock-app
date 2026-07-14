import 'package:flutter/foundation.dart';

@immutable
class Lap {
  final int number;

  /// Total elapsed time when this lap was recorded.
  final Duration totalTime;

  /// Time taken since the previous lap.
  final Duration lapTime;

  const Lap({
    required this.number,
    required this.totalTime,
    required this.lapTime,
  });

  bool get isFirst => number == 1;

  String get totalFormatted => _format(totalTime);

  String get lapFormatted => _format(lapTime);

  static String _format(Duration d) {
    final hours = d.inHours;

    final minutes =
        d.inMinutes.remainder(60);

    final seconds =
        d.inSeconds.remainder(60);

    final hundredths =
        (d.inMilliseconds ~/ 10) % 100;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:'
          '${minutes.toString().padLeft(2, '0')}:'
          '${seconds.toString().padLeft(2, '0')}.'
          '${hundredths.toString().padLeft(2, '0')}';
    }

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}.'
        '${hundredths.toString().padLeft(2, '0')}';
  }

  @override
  String toString() {
    return 'Lap('
        'number: $number, '
        'lap: $lapFormatted, '
        'total: $totalFormatted'
        ')';
  }
}