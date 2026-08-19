import 'package:flutter/material.dart';

/// Brand palette. Charcoal and red-orange, sampled from the CraftProof mark.
abstract final class AppColors {
  /// Dark panel behind the wordmark.
  static const Color ink = Color(0xFF2B2B2B);

  /// Accent — the wordmark's "PROOF", rules, and links.
  static const Color brandRed = Color(0xFFEE3014);

  /// Page / form background.
  static const Color surface = Color(0xFFF7F7F7);

  /// Input fill.
  static const Color field = Color(0xFFE4E4E4);

  /// Field labels such as EMAIL and PASSWORD.
  static const Color label = Color(0xFF4A4A4A);

  /// Placeholder text inside inputs, and the "OR" separator label.
  static const Color hint = Color(0xFF9A9A9A);

  /// Hairline rules and secondary button outlines.
  static const Color divider = Color(0xFFDCDCDC);

  /// Sits a step above [surface] — the secondary button fill.
  static const Color panel = Color(0xFFFFFFFF);

  /// Primary text on [ink].
  static const Color onInk = Color(0xFFFFFFFF);

  /// Secondary text on [ink], e.g. the header subtitle.
  static const Color onInkMuted = Color(0xFFB5B5B5);
}
