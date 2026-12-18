import 'package:flutter/material.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Stylized Zevro "Z" brand mark and optional wordmark.
class ZevroLogo extends StatelessWidget {
  const ZevroLogo({
    super.key,
    this.size = 64,
    this.showWordmark = true,
    this.subtitle,
    this.onDark = false,
  });

  final double size;
  final bool showWordmark;
  final String? subtitle;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final titleColor =
        onDark ? ZevroColors.textOnDark : ZevroColors.textPrimary;
    final subColor =
        onDark ? ZevroColors.textMutedDark : ZevroColors.textSecondary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: ZevroColors.primary.withValues(alpha: 0.42),
                blurRadius: size * 0.45,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'Z',
            style: TextStyle(
              color: Colors.white,
              fontSize: size * 0.56,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              height: 1,
            ),
          ),
        ),
        if (showWordmark) ...[
          SizedBox(height: size * 0.22),
          Text(
            'Zevro',
            style: TextStyle(
              color: titleColor,
              fontSize: size * 0.44,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),
        ],
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: subColor,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
