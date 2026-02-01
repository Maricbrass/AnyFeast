import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'personalization_gate_screen.dart';

class MealPreviewScreen extends StatelessWidget {
  const MealPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6), // background-light
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Color(0xFF0D1B12),
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          shadowColor: Colors.black.withValues(alpha: 0.1),
                          elevation: 2,
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Progress bar
                      Row(
                        children: [
                          Container(
                            height: 6,
                            width: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            height: 6,
                            width: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            height: 6,
                            width: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            height: 6,
                            width: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Here\'s a preview of your meal plan',
                    style: GoogleFonts.manrope(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0D1B12),
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Step 3 of 4',
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF991B1B),
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            // Main content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  // Info Banner
                  Container(
                    margin: const EdgeInsets.only(bottom: 24.0),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.1),
                      border: Border.all(
                        color: const Color(0xFFEF4444).withValues(alpha: 0.2),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info,
                          color: Color(0xFFEF4444),
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'This is a preview. Unlock your full personalised plan next.',
                            style: GoogleFonts.manrope(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0D1B12).withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Meal Cards
                  _buildMealCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDB62AbfxitM3ZMrLqpRAv8LJy1OwE1cFYHCyLnjs4Q6m22elPI_bs1ehJAJ-P_uruqdgydqfbryv2TwQBMhDUfpi8RZsbqShjBFSQDmWxfLG7-RFqWyHHIfN1BUY_u3UbtGqToXwCfhNY_J_mTpI0cM8cP4HpbxEzvV6-YlXC7x9MHr9DHDo-pJMSDUzepMZPFzjXSge555LhUhvDXwH7a6euVw8qwGfLzU-G1ryQnfaz1P2-2Bj6KeEfRhKkHr6ulbDywUncn-j8',
                    mealType: 'BREAKFAST',
                    title: 'Zesty Lemon Salmon',
                    time: '20 mins',
                    calories: '450 kcal',
                  ),
                  const SizedBox(height: 16),
                  _buildMealCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDcviWbJEQ41wEEh4wePcBiJx-YiAkOoQmV5SlsTPwSQzIKzdrCSlGHKcRolm5lmcFWKTuNrco92VCCf9V8JPvMDsH_p1-Q1U2pbaJij5EM4sqDewlhFhTzam8_ulNoyjc_0pILpLCByM7cSm3oOT3_rf9Mm03obj7bzijx5WdzytzC7pxb9Ye4fYjMctoNwRVCGr6vpsuU36b9IKkzvcBk978gVfSJuvAeQnkkPVoyawGOY6zDphWUXpGz3pCx9J8nC-5be2bTsIQ',
                    mealType: 'LUNCH',
                    title: 'Mediterranean Chickpea Salad',
                    time: '15 mins',
                    calories: '380 kcal',
                  ),
                  const SizedBox(height: 16),
                  _buildMealCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAadntBkM5_qBrlP3_vHViOQi3udDUXdttyHpVpYklJiS8QnoXmyDobr-A5iQXWwgnKpSDKZleTTP6XRfMHRUSBKLHamlM1dO57mN9shHXYuHiBN0H8dHbqRVC1egBlmuRNmtfHL75HZMezTF__cAHNxojFeBpoQsY_4uGhOTibTpxFx1YJ4wNtACC5WAndWiyFvVMkQBFksxMveQsnTmKzE0fMFxc-YpMhkHdeAh4Qq1W4qRwJowkrx7lzHNiEB7Ct18vmz6iTV9I',
                    mealType: 'DINNER',
                    title: 'Avocado & Quinoa Power Bowl',
                    time: '10 mins',
                    calories: '410 kcal',
                  ),
                  const SizedBox(height: 100), // Space for footer
                ],
              ),
            ),
          ],
        ),
      ),
      // Sticky Footer
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.8),
          border: const Border(
            top: BorderSide(
              color: Color(0xFFE5E7EB),
              width: 1,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PersonalizationGateScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: const Color(0xFF0D1B12),
                minimumSize: const Size(double.infinity, 64),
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Unlock Full Plan'),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Cancel anytime. 7-day free trial included.',
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6B7280),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard({
    required String imageUrl,
    required String mealType,
    required String title,
    required String time,
    required String calories,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with overlay
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                // Time badge
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.timer,
                          size: 14,
                          color: Color(0xFFEF4444),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          time,
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0D1B12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mealType,
                    style: GoogleFonts.manrope(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFEF4444),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0D1B12),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        size: 16,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        calories,
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF991B1B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
