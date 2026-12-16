import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uiapp/models/money.dart';

class MoneySummaryRow extends StatelessWidget {
  const MoneySummaryRow({
    super.key,
    required this.label,
    required this.amountInPaisa,
    this.emphasized = false,
    this.labelColor,
    this.amountColor,
  });

  final String label;
  final int amountInPaisa;
  final bool emphasized;
  final Color? labelColor;
  final Color? amountColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final fontSize = emphasized ? 15.0 : 12.0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              color: labelColor ?? colors.onSurface,
              fontSize: fontSize,
              fontWeight: emphasized ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          formatPaisa(amountInPaisa),
          style: GoogleFonts.dmSans(
            color: amountColor ??
                (emphasized ? colors.primary : colors.onSurface),
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
