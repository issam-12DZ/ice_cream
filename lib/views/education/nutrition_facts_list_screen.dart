import 'package:flutter/material.dart';
import '../../models/fruit_model.dart';
import 'nutrition_facts_screen.dart';
import '../../utils/constants.dart';

class NutritionFactsListScreen extends StatelessWidget {
  const NutritionFactsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('المعلومات الغذائية'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppFruits.allFruits.length,
        itemBuilder: (context, index) {
          final fruit = AppFruits.allFruits[index];
          return _buildFruitCard(context, fruit);
        },
      ),
    );
  }

  Widget _buildFruitCard(BuildContext context, Fruit fruit) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Image.asset(
            fruit.imagePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Text(
                  fruit.nameAr.substring(0, 1),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ),
        title: Text(fruit.nameAr),
        subtitle: Text(
          fruit.healthBenefits.take(2).join(' • '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NutritionFactsScreen(fruit: fruit),
            ),
          );
        },
      ),
    );
  }
}