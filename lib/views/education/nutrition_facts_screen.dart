import 'package:flutter/material.dart';
import '../../models/fruit_model.dart';
import '../../utils/constants.dart';

class NutritionFactsScreen extends StatelessWidget {
  final Fruit fruit;

  const NutritionFactsScreen({super.key, required this.fruit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text('معلومات عن ${fruit.nameAr}'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du fruit
            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(75),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Image.asset(
                  fruit.imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Text(
                        fruit.nameAr,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Faits amusants
            _buildSection(
              title: '💡 معلومة ممتعة',
              content: fruit.funFact,
            ),
            const SizedBox(height: 16),

            // Saison
            _buildSection(
              title: '📅 موسم النمو',
              content: fruit.season,
            ),
            const SizedBox(height: 16),

            // Bienfaits pour la santé
            _buildSection(
              title: '❤️ الفوائد الصحية',
              content: '',
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: fruit.healthBenefits.map((benefit) {
                    return Chip(
                      label: Text(benefit),
                      backgroundColor: Colors.green.shade50,
                    );
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Faits nutritionnels
            _buildSection(
              title: '📊 الحقائق الغذائية',
              content: '',
              children: [
                Table(
                  columnWidths: const {
                    0: FlexColumnWidth(2),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    ...fruit.nutritionFacts.entries.map((entry) {
                      return TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(
                              entry.key,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(entry.value),
                          ),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Conseil santé
            Card(
              color: Colors.blue.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🍎 نصيحة صحية',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'تناول مجموعة متنوعة من الفواكه يومياً يساعد في الحصول على جميع الفيتامينات والمعادن التي يحتاجها جسمك!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    List<Widget>? children,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            if (content.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(content),
            ],
            if (children != null) ...[
              const SizedBox(height: 8),
              ...children,
            ],
          ],
        ),
      ),
    );
  }
}