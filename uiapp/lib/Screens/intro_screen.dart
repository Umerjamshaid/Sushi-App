import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uiapp/Components/button.dart';
import 'package:uiapp/Themes/Colors.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final heroTextColor = isDark ? Colors.white : colors.onSurface;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF242C25) : colors.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final heroHeight = (constraints.maxHeight * 0.28)
                .clamp(120.0, 230.0)
                .toDouble();
            final orbitSize = (constraints.maxWidth * 0.72)
                .clamp(180.0, 255.0)
                .toDouble();
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(26, 18, 26, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: heroTextColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: const Icon(
                                Icons.ramen_dining,
                                color: Color(0xFFF7A58D),
                                size: 21,
                              ),
                            ),
                            const SizedBox(width: 11),
                            Text(
                              'SUSHI ORBIT',
                              style: GoogleFonts.dmSans(
                                fontSize: 14,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w800,
                                color: heroTextColor,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Center(
                            child: SizedBox(
                              width: orbitSize,
                              height: heroHeight > orbitSize
                                  ? heroHeight
                                  : orbitSize,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: orbitSize,
                                    height: orbitSize,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: heroTextColor.withValues(
                                        alpha: 0.045,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: orbitSize * 0.84,
                                    height: orbitSize * 0.84,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: heroTextColor.withValues(
                                          alpha: 0.12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Image.asset(
                                    'lib/images/salmon_egg.png',
                                    height: heroHeight * 0.88,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'A little joy,\nrolled fresh.',
                          style: GoogleFonts.dmSerifDisplay(
                            fontSize: 43,
                            height: 1.03,
                            color: heroTextColor,
                          ),
                        ),
                        const SizedBox(height: 13),
                        Text(
                          'Thoughtful sushi, made to brighten your day. Find your next favorite in a few taps.',
                          style: GoogleFonts.dmSans(
                            fontSize: 14,
                            height: 1.55,
                            color: heroTextColor.withValues(alpha: 0.72),
                          ),
                        ),
                        const SizedBox(height: 24),
                        MyButton(
                          text: 'Explore the menu',
                          onTap: () =>
                              Navigator.pushNamed(context, '/menu_screen'),
                        ),
                        const SizedBox(height: 13),
                        Center(
                          child: Text(
                            'FRESHLY PREPARED · KARACHI',
                            style: GoogleFonts.dmSans(
                              color: heroTextColor.withValues(alpha: 0.72),
                              fontSize: 9,
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
