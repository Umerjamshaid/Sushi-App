import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:uiapp/Themes/Colors.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF242C25),
      body: SafeArea(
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
                      color: Colors.white.withValues(alpha: 0.1),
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
                    'SUSHI MAN',
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 255,
                        height: 255,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.045),
                        ),
                      ),
                      Container(
                        width: 215,
                        height: 215,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                      ),
                      Image.asset(
                        'lib/images/salmon_egg.png',
                        height: 205,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                'A little joy,\nrolled fresh.',
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 43,
                  height: 1.03,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 13),
              Text(
                'Thoughtful sushi, made to brighten your day. Find your next favorite in a few taps.',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  height: 1.55,
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: shadcn.PrimaryButton(
                  onPressed: () => Navigator.pushNamed(context, '/menu_screen'),
                  trailing: const Icon(Icons.arrow_forward_rounded, size: 18),
                  child: Text(
                    'Explore the menu',
                    style: GoogleFonts.dmSans(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 13),
              Center(
                child: Text(
                  'FRESHLY PREPARED · KARACHI',
                  style: GoogleFonts.dmSans(
                    color: Colors.white.withValues(alpha: 0.48),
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
    );
  }
}
