import 'package:flutter/material.dart';
import '../models/child.dart';
import '../utils/theme.dart';
import '../utils/animations.dart';

class AgeSelectionScreen extends StatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  AgeCategory? selectedAge;

  final List<Map<String, dynamic>> ageCategories = [
    {
      'category': AgeCategory.toddler,
      'icon': Icons.child_care,
      'color': const Color(0xFF6366F1),
      'description': 'Bayi dan balita memerlukan perhatian khusus untuk perkembangan optimal',
    },
    {
      'category': AgeCategory.preschool,
      'icon': Icons.toys,
      'color': const Color(0xFF10B981),
      'description': 'Usia pra-sekolah adalah fase bermain dan eksplorasi',
    },
    {
      'category': AgeCategory.schoolAge,
      'icon': Icons.school,
      'color': const Color(0xFFF59E0B),
      'description': 'Anak sekolah mulai belajar berkomunikasi dengan dunia',
    },
  ];

  void _selectAge(AgeCategory category) {
    setState(() {
      selectedAge = category;
    });
    
    // Delay untuk menunjukkan animasi sebelum navigate
    Future.delayed(const Duration(milliseconds: 300), () {
      Navigator.pop(context, category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Usia Anak'),
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header info with gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryColor.withValues(alpha: 0.1),
                    AppTheme.secondaryColor.withValues(alpha: 0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.borderColor,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pilih Kategori Usia',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Konten akan disesuaikan berdasarkan tahap perkembangan anak Anda',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textLight,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Age category cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: List.generate(
                  ageCategories.length,
                  (index) {
                    final age = ageCategories[index];
                    final category = age['category'] as AgeCategory;
                    final isSelected = selectedAge == category;
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: CustomAnimations.slideInFromBottomAnimation(
                        duration: Duration(milliseconds: 400 + (index * 150)),
                        child: GestureDetector(
                          onTap: () => _selectAge(category),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? age['color'] : AppTheme.borderColor,
                                width: isSelected ? 2 : 1,
                              ),
                              color: Colors.white,
                              boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: (age['color'] as Color).withValues(alpha: 0.2),
                                      blurRadius: 12,
                                      spreadRadius: 4,
                                    ),
                                  ]
                                : [],
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: (age['color'] as Color).withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  child: Icon(
                                    age['icon'] as IconData,
                                    color: age['color'],
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        category.label,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        age['description'],
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.textLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    decoration: BoxDecoration(
                                      color: age['color'],
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(6),
                                    child: const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 18,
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
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
