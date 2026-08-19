import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Charcoal panel carrying the mark, a heading, and a strapline.
///
/// Bleeds under the status bar, so it pads by the top inset rather than using
/// [SafeArea]. [title] is an [InlineSpan] so callers can colour parts of the
/// heading independently — the login screen splits CRAFT/PROOF, while other
/// screens pass a single plain span.
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, required this.title, required this.subtitle});

  final InlineSpan title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      color: AppColors.ink,
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.of(context).padding.top + 40,
        24,
        28,
      ),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          const _BrandMark(),
          const SizedBox(height: 26),
          Text.rich(
            title,
            style: textTheme.displaySmall?.copyWith(
              fontWeight: AppFonts.black,
              letterSpacing: -0.5,
              height: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.onInkMuted),
          ),
        ],
      ),
    );
  }
}

/// The CraftProof mark: a light bar beside a red square holding a check.
/// Drawn rather than loaded from `assets/icons/craftproof-icon.png`, which is
/// the light-background variant and would lose its dark panel against [ink].
class _BrandMark extends StatelessWidget {
  const _BrandMark();

  static const double _height = 46;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: Row(
        mainAxisSize: .min,
        children: [
          Container(width: 20, color: AppColors.onInk),
          const SizedBox(width: 4),
          Container(
            width: 44,
            color: AppColors.brandRed,
            alignment: .center,
            child: const Icon(Icons.check, color: AppColors.ink, size: 30),
          ),
        ],
      ),
    );
  }
}
