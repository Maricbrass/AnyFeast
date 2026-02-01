import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'meal_plan_preview_screen.dart';

class DietaryPreferencesScreen extends StatefulWidget {
  const DietaryPreferencesScreen({super.key});

  @override
  State<DietaryPreferencesScreen> createState() => _DietaryPreferencesScreenState();
}

class _DietaryPreferencesScreenState extends State<DietaryPreferencesScreen> {
  String? selectedDiet = 'non_vegetarian'; // Default selected
  final Set<String> selectedAllergies = {}; // Track selected allergies
  String allergySearchQuery = ''; // For searching allergies
  final FocusNode searchFocusNode = FocusNode(); // To track search field focus
  final ScrollController scrollController = ScrollController(); // For scrolling
  final GlobalKey searchKey = GlobalKey(); // Key for search field

  final List<Map<String, dynamic>> diets = [
    {
      'id': 'vegetarian',
      'title': 'Vegetarian',
    },
    {
      'id': 'non_vegetarian',
      'title': 'Non-Vegetarian',
    },
    {
      'id': 'vegan',
      'title': 'Vegan',
    },
  ];

  final List<String> possibleAllergies = [
    'Peanuts',
    'Tree Nuts',
    'Milk',
    'Eggs',
    'Fish',
    'Shellfish',
    'Wheat',
    'Soy',
    'Sesame',
    'Mustard',
    'Celery',
    'Sulfites',
  ];

  List<String> get filteredAllergies {
    if (allergySearchQuery.isEmpty) {
      return possibleAllergies.where((allergy) => !selectedAllergies.contains(allergy)).toList();
    }
    return possibleAllergies
        .where((allergy) =>
            allergy.toLowerCase().contains(allergySearchQuery.toLowerCase()) &&
            !selectedAllergies.contains(allergy))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    searchFocusNode.addListener(() {
      if (searchFocusNode.hasFocus) {
        // Scroll to make search field visible
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Scrollable.ensureVisible(
            searchKey.currentContext!,
            alignment: 0.1, // Position search field near top
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        });
      }
      setState(() {}); // Rebuild when focus changes
    });
  }

  @override
  void dispose() {
    searchFocusNode.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6), // background-light
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          Icons.chevron_left,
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
                              color: const Color(0xFFEF4444).withValues(alpha: 0.2),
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
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Step 2 of 4',
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: const Color(0xFFEF4444),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Any dietary preferences?',
                    style: GoogleFonts.manrope(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0D1B12),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'You can skip this for now.',
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF6B7280),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            // Main content - scrollable
            Expanded(
              child: GestureDetector(
                onTap: () {
                  // Dismiss keyboard when tapping outside
                  FocusScope.of(context).unfocus();
                },
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.only(bottom: keyboardHeight),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'I am...',
                          style: GoogleFonts.manrope(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0D1B12),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Diet options
                        ...diets.map((diet) => _buildDietOption(diet)),
                        const SizedBox(height: 32),
                        // Allergies selection
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Allergies or dislikes',
                              style: GoogleFonts.manrope(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0D1B12),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Selected allergies
                            if (selectedAllergies.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Selected:',
                                    style: GoogleFonts.manrope(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF991B1B),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8.0,
                                    runSpacing: 8.0,
                                    children: selectedAllergies.map((allergy) => _buildSelectedAllergyChip(allergy)).toList(),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            // Search bar for allergies
                            TextField(
                              key: searchKey,
                              focusNode: searchFocusNode,
                              onChanged: (value) {
                                setState(() {
                                  allergySearchQuery = value;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Search allergies...',
                                hintStyle: GoogleFonts.manrope(
                                  fontSize: 16,
                                  color: const Color(0xFF9CA3AF),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide(
                                    color: const Color(0xFFE5E7EB),
                                    width: 2,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                              ),
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                color: const Color(0xFF0D1B12),
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (searchFocusNode.hasFocus || allergySearchQuery.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Custom allergy option
                                  if (allergySearchQuery.isNotEmpty && !possibleAllergies.contains(allergySearchQuery) && !selectedAllergies.contains(allergySearchQuery))
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 8.0),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            selectedAllergies.add(allergySearchQuery);
                                            allergySearchQuery = '';
                                            FocusScope.of(context).unfocus();
                                          });
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEF4444).withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(
                                              color: const Color(0xFFEF4444),
                                              width: 1,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.add,
                                                color: Color(0xFFEF4444),
                                                size: 20,
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                'Add "$allergySearchQuery"',
                                                style: GoogleFonts.manrope(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: const Color(0xFF0D1B12),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  // Filtered allergy chips
                                  Wrap(
                                    spacing: 8.0,
                                    runSpacing: 8.0,
                                    children: filteredAllergies.map((allergy) => _buildAllergyChip(allergy)).toList(),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 8),
                            Text(
                              "We'll exclude these from your personalized meal plans.",
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Footer - static at bottom
            Container(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  TextButton(
                    onPressed: () {
                      // Skip and navigate to next
                    },
                    child: Text(
                      'Skip for now',
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MealPlanPreviewScreen(),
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
                    child: const Text('Generate Preview'),
                  ),
                  const SizedBox(height: 10), // iOS home indicator
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDietOption(Map<String, dynamic> diet) {
    final isSelected = selectedDiet == diet['id'];
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDiet = diet['id'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFEF4444).withValues(alpha: 0.1)
              : Colors.white,
          border: Border.all(
            color: isSelected
                ? const Color(0xFFEF4444)
                : const Color(0xFFE5E7EB),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(32),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              diet['title'],
              style: GoogleFonts.manrope(
                fontSize: 18,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: const Color(0xFF0D1B12),
              ),
            ),
            // Custom radio indicator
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

  Widget _buildAllergyChip(String allergy) {
    final isSelected = selectedAllergies.contains(allergy);
    return FilterChip(
      label: Text(
        allergy,
        style: GoogleFonts.manrope(
          fontSize: 16,
          color: const Color(0xFF0D1B12),
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (selected) {
            selectedAllergies.add(allergy);
          } else {
            selectedAllergies.remove(allergy);
          }
        });
      },
      selectedColor: const Color(0xFFEF4444).withValues(alpha: 0.2),
      backgroundColor: Colors.white,
      checkmarkColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? const Color(0xFFEF4444) : const Color(0xFFE5E7EB),
          width: 2,
        ),
      ),
    );
  }

  Widget _buildSelectedAllergyChip(String allergy) {
    return Chip(
      label: Text(
        allergy,
        style: GoogleFonts.manrope(
          fontSize: 16,
          color: Colors.white,
        ),
      ),
      backgroundColor: const Color(0xFFEF4444),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      deleteIcon: const Icon(
        Icons.clear,
        color: Colors.white,
        size: 18,
      ),
      onDeleted: () {
        setState(() {
          selectedAllergies.remove(allergy);
        });
      },
    );
  }
}
