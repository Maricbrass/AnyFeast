import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'health_goal_screen.dart';

class ActivityLevelScreen extends StatefulWidget {
  const ActivityLevelScreen({super.key});

  @override
  State<ActivityLevelScreen> createState() => _ActivityLevelScreenState();
}

class _ActivityLevelScreenState extends State<ActivityLevelScreen> {
  String? _selectedActivity;

  final List<Map<String, dynamic>> activities = [
    {
      'id': 'sedentary',
      'title': 'Sedentary',
      'description': 'Little to no exercise',
      'icon': Icons.chair,
      'multiplier': 1.2,
    },
    {
      'id': 'lightly_active',
      'title': 'Lightly Active',
      'description': 'Light exercise 1-3 days/week',
      'icon': Icons.directions_walk,
      'multiplier': 1.375,
    },
    {
      'id': 'moderately_active',
      'title': 'Moderately Active',
      'description': 'Moderate exercise 3-5 days/week',
      'icon': Icons.directions_run,
      'multiplier': 1.55,
    },
    {
      'id': 'very_active',
      'title': 'Very Active',
      'description': 'Hard exercise 6-7 days/week',
      'icon': Icons.fitness_center,
      'multiplier': 1.725,
    },
    {
      'id': 'extremely_active',
      'title': 'Extremely Active',
      'description': 'Very hard exercise & physical job',
      'icon': Icons.sports_soccer,
      'multiplier': 1.9,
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
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '5 of 6',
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
                'What\'s your activity level?',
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
                'Activity level affects your daily calorie needs.',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              // Activity options
              Expanded(
                child: ListView(
                  children: activities.map((activity) => _buildActivityOption(activity)).toList(),
                ),
              ),
              const SizedBox(height: 24),
              // Continue button
              ElevatedButton(
                onPressed: _selectedActivity != null
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HealthGoalScreen(),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedActivity != null
                      ? const Color(0xFFEF4444)
                      : const Color(0xFFCFE7D7),
                  foregroundColor: _selectedActivity != null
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
                  shadowColor: _selectedActivity != null
                      ? const Color(0xFFEF4444).withValues(alpha: 0.2)
                      : Colors.transparent,
                  elevation: _selectedActivity != null ? 8 : 0,
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityOption(Map<String, dynamic> activity) {
    final isSelected = _selectedActivity == activity['id'];
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedActivity = activity['id'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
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
                activity['icon'],
                color: const Color(0xFF0D1B12),
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity['title'],
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0D1B12),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activity['description'],
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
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
