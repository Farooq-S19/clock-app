import 'dart:async';

import 'package:flutter/material.dart';

class TimerProvider extends ChangeNotifier {
  Timer? _timer;

  Duration _duration = Duration.zero;
  Duration _remaining = Duration.zero;

  bool _isRunning = false;
  bool _isCompleted = false;

  // =====================
  // Getters
  // =====================

  Duration get duration => _duration;

  Duration get remaining => _remaining;

  bool get isRunning => _isRunning;

  bool get isCompleted => _isCompleted;

  bool get hasTime => _duration > Duration.zero;

  double get progress {
    if (_duration.inMilliseconds == 0) return 0;

    return _remaining.inMilliseconds /
        _duration.inMilliseconds;
  }

  String get formattedTime => _format(_remaining);

  // =====================
  // Presets
  // =====================

  void setDuration(Duration value) {
    if (_isRunning) return;

    _duration = value;
    _remaining = value;
    _isCompleted = false;

    notifyListeners();
  }

  // =====================
  // Controls
  // =====================

  void start() {
    if (_isRunning) return;

    if (_remaining == Duration.zero) return;

    _isRunning = true;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (_remaining > const Duration(seconds: 1)) {
          _remaining -= const Duration(seconds: 1);
        } else {
          _remaining = Duration.zero;
          _complete();
        }

        notifyListeners();
      },
    );

    notifyListeners();
  }

  void pause() {
    _timer?.cancel();
    _isRunning = false;

    notifyListeners();
  }

  void reset() {
    _timer?.cancel();

    _remaining = _duration;

    _isRunning = false;

    _isCompleted = false;

    notifyListeners();
  }

  void _complete() {
    _timer?.cancel();

    _isRunning = false;

    _isCompleted = true;
  }

  // =====================
  // Helpers
  // =====================

  String _format(Duration d) {
    final hours = d.inHours;

    final minutes =
        d.inMinutes.remainder(60);

    final seconds =
        d.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:'
          '${minutes.toString().padLeft(2, '0')}:'
          '${seconds.toString().padLeft(2, '0')}';
    }

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}