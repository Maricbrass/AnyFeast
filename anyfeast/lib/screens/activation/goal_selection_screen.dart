import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dietary_preferences_screen.dart';

class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  String? selectedGoal = 'lose_weight'; // Default selected

  final List<Map<String, dynamic>> goals = [
    {
      'id': 'lose_weight',
      'title': 'Lose Weight',
      'description': 'Reach your ideal weight safely',
      'icon': Icons.monitor_weight_outlined,
    },
    {
      'id': 'eat_healthy',
      'title': 'Eat Healthy',
      'description': 'Focus on nutrient-dense foods',
      'icon': Icons.restaurant_menu,
    },
    {
      'id': 'gain_muscle',
      'title': 'Gain Muscle',
      'description': 'Fuel your workouts and growth',
      'icon': Icons.fitness_center,
    },
    {
      'id': 'save_time',
      'title': 'Save Time',
      'description': 'Quick and easy meal prep',
      'icon': Icons.schedule,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6), // background-light
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Color(0xFF0D1B12),
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Step 1 of 4',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: Color(0xFF0D1B12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48), // Spacer
                ],
              ),
            ),
            // Main content - scrollable
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),
                      Text(
                        'What\'s your main goal?',
                        style: GoogleFonts.manrope(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0D1B12),
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'We\'ll tailor your meals around this.',
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF991B1B),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Options
                      ...goals.map((goal) => _buildGoalOption(goal)),
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ),
            // Footer - static at bottom
            Container(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Progress bar
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFE7D7).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: 0.25, // 1/4
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Continue button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DietaryPreferencesScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      foregroundColor: const Color(0xFF0D1B12),
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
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
          ],
        ),
      ),
    );
  }

  Widget _buildGoalOption(Map<String, dynamic> goal) {
    final isSelected = selectedGoal == goal['id'];
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedGoal = goal['id'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFEF4444).withValues(alpha: 0.1)
              : Colors.white,
          border: Border.all(
            color: isSelected
                ? const Color(0xFFEF4444)
                : const Color(0xFFCFE7D7),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFEF4444).withValues(alpha: 0.2)
                    : const Color(0xFFF6F8F6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                goal['icon'],
                color: const Color(0xFF0D1B12),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    goal['title'],
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0D1B12),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    goal['description'],
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF991B1B),
                    ),
                  ),
                ],
              ),
            ),
            // Custom radio indicator
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFCFE7D7),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0D1B12),
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
