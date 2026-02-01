import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'weight_screen.dart';

class HeightScreen extends StatefulWidget {
  const HeightScreen({super.key});

  @override
  State<HeightScreen> createState() => _HeightScreenState();
}

class _HeightScreenState extends State<HeightScreen> {
  bool _isMetric = true; // true for cm, false for ft/in
  int _heightCm = 170;
  int _heightFt = 5;
  int _heightIn = 7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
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
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '3 of 6',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFEF4444),
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 32),
              // Question
              Text(
                'What\'s your height?',
                style: GoogleFonts.manrope(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0D1B12),
                  height: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Height affects your daily calorie and nutrient requirements.',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Unit toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isMetric = true;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _isMetric ? const Color(0xFFEF4444) : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'cm',
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: _isMetric ? Colors.white : const Color(0xFF6B7280),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isMetric = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !_isMetric ? const Color(0xFFEF4444) : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'ft',
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: !_isMetric ? Colors.white : const Color(0xFF6B7280),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Height display
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _isMetric
                          ? '$_heightCm'
                          : '$_heightFt\' $_heightIn"',
                      style: GoogleFonts.manrope(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0D1B12),
                      ),
                    ),
                    Text(
                      _isMetric ? 'centimeters' : 'feet & inches',
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Picker
              if (_isMetric) _buildCmPicker() else _buildFtInPicker(),
              const Spacer(),
              // Continue button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WeightScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  foregroundColor: const Color(0xFF0D1B12),
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  textStyle: GoogleFonts.manrope(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                  shadowColor: const Color(0xFFEF4444).withValues(alpha: 0.2),
                  elevation: 8,
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCmPicker() {
    return SizedBox(
      height: 150,
      child: ListWheelScrollView.useDelegate(
        itemExtent: 50,
        diameterRatio: 1.5,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: (index) {
          setState(() {
            _heightCm = 120 + index;
          });
        },
        childDelegate: ListWheelChildBuilderDelegate(
          builder: (context, index) {
            final height = 120 + index;
            final isSelected = height == _heightCm;
            return Container(
              height: 50,
              alignment: Alignment.center,
              child: Text(
                '$height',
                style: GoogleFonts.manrope(
                  fontSize: isSelected ? 24 : 20,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                  color: isSelected ? const Color(0xFFEF4444) : const Color(0xFF6B7280),
                ),
              ),
            );
          },
          childCount: 121, // 120 to 240 cm
        ),
      ),
    );
  }

  Widget _buildFtInPicker() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Feet picker
        SizedBox(
          width: 80,
          height: 150,
          child: ListWheelScrollView.useDelegate(
            itemExtent: 50,
            diameterRatio: 1.5,
            physics: const FixedExtentScrollPhysics(),
            onSelectedItemChanged: (index) {
              setState(() {
                _heightFt = 3 + index;
              });
            },
            childDelegate: ListWheelChildBuilderDelegate(
              builder: (context, index) {
                final feet = 3 + index;
                final isSelected = feet == _heightFt;
                return Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: Text(
                    '$feet',
                    style: GoogleFonts.manrope(
                      fontSize: isSelected ? 24 : 20,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                      color: isSelected ? const Color(0xFFEF4444) : const Color(0xFF6B7280),
                    ),
                  ),
                );
              },
              childCount: 4, // 3 to 6 feet
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "'",
            style: GoogleFonts.manrope(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0D1B12),
            ),
          ),
        ),
        // Inches picker
        SizedBox(
          width: 80,
          height: 150,
          child: ListWheelScrollView.useDelegate(
            itemExtent: 50,
            diameterRatio: 1.5,
            physics: const FixedExtentScrollPhysics(),
            onSelectedItemChanged: (index) {
              setState(() {
                _heightIn = index;
              });
            },
            childDelegate: ListWheelChildBuilderDelegate(
              builder: (context, index) {
                final inches = index;
                final isSelected = inches == _heightIn;
                return Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: Text(
                    '$inches',
                    style: GoogleFonts.manrope(
                      fontSize: isSelected ? 24 : 20,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                      color: isSelected ? const Color(0xFFEF4444) : const Color(0xFF6B7280),
                    ),
                  ),
                );
              },
              childCount: 12, // 0 to 11 inches
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            '"',
            style: GoogleFonts.manrope(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0D1B12),
            ),
          ),
        ),
      ],
    );
  }
}
