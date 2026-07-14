import 'dart:async';

import 'package:flutter/material.dart';

import '../models/lap.dart';

class StopwatchProvider extends ChangeNotifier {
  final Stopwatch _stopwatch = Stopwatch();

  Timer? _timer;

  final List<Lap> _laps = [];

  Duration _lastLapTime = Duration.zero;

  // ----------------------------
  // Getters
  // ----------------------------

  bool get isRunning => _stopwatch.isRunning;

  Duration get elapsed => _stopwatch.elapsed;

  List<Lap> get laps => List.unmodifiable(_laps);

  String get formattedTime => _formatDuration(elapsed);

  bool get hasLaps => _laps.isNotEmpty;

  Lap? get fastestLap {
    if (_laps.isEmpty) return null;

    return _laps.reduce(
      (a, b) =>
          a.lapTime < b.lapTime
              ? a
              : b,
    );
  }

  Lap? get slowestLap {
    if (_laps.isEmpty) return null;

    return _laps.reduce(
      (a, b) =>
          a.lapTime > b.lapTime
              ? a
              : b,
    );
  }

  // ----------------------------
  // Controls
  // ----------------------------

  void start() {
    if (_stopwatch.isRunning) return;

    _stopwatch.start();

    _timer ??= Timer.periodic(
      const Duration(milliseconds: 30),
      (_) {
        notifyListeners();
      },
    );

    notifyListeners();
  }

  void pause() {
    if (!_stopwatch.isRunning) return;

    _stopwatch.stop();

    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _timer = null;

    _stopwatch
      ..stop()
      ..reset();

    _laps.clear();

    _lastLapTime = Duration.zero;

    notifyListeners();
  }

  // ----------------------------
  // Lap
  // ----------------------------

  void addLap() {
    if (!_stopwatch.isRunning) return;

    final current = elapsed;

    final lapDuration =
        current - _lastLapTime;

    _laps.insert(
      0,
      Lap(
        number: _laps.length + 1,
        totalTime: current,
        lapTime: lapDuration,
      ),
    );

    _lastLapTime = current;

    notifyListeners();
  }

  // ----------------------------
  // Helpers
  // ----------------------------

  String _formatDuration(Duration d) {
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
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}