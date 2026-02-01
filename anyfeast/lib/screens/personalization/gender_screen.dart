import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'height_screen.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? _selectedGender;

  final List<Map<String, dynamic>> genders = [
    {
      'id': 'female',
      'title': 'Female',
      'icon': Icons.female,
    },
    {
      'id': 'male',
      'title': 'Male',
      'icon': Icons.male,
    },
    {
      'id': 'other',
      'title': 'Other',
      'icon': Icons.person,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Progress indicator
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '2 of 6',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFEF4444),
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 48),
              // Question
              Text(
                'What\'s your gender?',
                style: GoogleFonts.manrope(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0D1B12),
                  height: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'This helps us provide more accurate nutritional recommendations.',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 64),
              // Gender options
              ...genders.map((gender) => _buildGenderOption(gender)),
              const Spacer(),
              // Continue button
              ElevatedButton(
                onPressed: _selectedGender != null
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HeightScreen(),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedGender != null
                      ? const Color(0xFFEF4444)
                      : const Color(0xFFCFE7D7),
                  foregroundColor: _selectedGender != null
                      ? const Color(0xFF0D1B12)
                      : const Color(0xFF9CA3AF),
                  minimumSize: const Size(double.infinity, 64),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  textStyle: GoogleFonts.manrope(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                  shadowColor: _selectedGender != null
                      ? const Color(0xFFEF4444).withValues(alpha: 0.2)
                      : Colors.transparent,
                  elevation: _selectedGender != null ? 8 : 0,
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGenderOption(Map<String, dynamic> gender) {
    final isSelected = _selectedGender == gender['id'];
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender['id'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEF4444).withValues(alpha: 0.1) : Colors.white,
          border: Border.all(
            color: isSelected ? const Color(0xFFEF4444) : const Color(0xFFE5E7EB),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFEF4444).withValues(alpha: 0.2)
                    : const Color(0xFFF6F8F6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                gender['icon'],
                color: const Color(0xFF0D1B12),
                size: 28,
              ),
            ),
            const SizedBox(width: 20),
            Text(
              gender['title'],
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0D1B12),
              ),
            ),
            const Spacer(),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFFEF4444) : Colors.transparent,
                border: Border.all(
                  color: isSelected ? const Color(0xFFEF4444) : const Color(0xFFE5E7EB),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
